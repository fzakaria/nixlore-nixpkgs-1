From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Tue, 23 Jul 2024 12:45:55 +0000
Message-ID: <303758.rc1688001746@nixpkgs.nixlore.dev>
In-Reply-To: <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1688001746
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +      -DGVM_CERT_RES_DIR=$out/share/gvm/cert \
> +      -DGVM_CA_DIR=$out/var/lib/gvm/gvmd/trusted_certs \
> +      -DGVM_LIB_INSTALL_DIR=$out/lib \
> +      -DGVM_SCANNER_CERTIFICATE=$out/var/lib/gvm/CA/servercert.pem \
> +      -DGVM_SCANNER_KEY=$out/var/lib/gvm/private/CA/serverkey.pem \
> +      -DGVM_CLIENT_CERTIFICATE=$out/var/lib/gvm/CA/clientcert.pem \
> +      -DGVM_CLIENT_KEY=$out/var/lib/gvm/private/CA/clientkey.pem \
> +      -DGVM_CA_CERTIFICATE=$out/var/lib/gvm/CA/cacert.pem \

Same here "gvm".
