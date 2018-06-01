module AcmePlugin
  class CertificateOutput
    def initialize(domain, cert, csr)
      @certificate = cert
      @domain = domain
      @csr = csr
    end

    def output
      display_info

      output_cert('cert.pem', @certificate)
      output_cert('key.pem', @csr.private_key.to_pem)
      output_cert('chain.pem', @certificate)
      output_cert('fullchain.pem', @certificate)
    end
  end
end
