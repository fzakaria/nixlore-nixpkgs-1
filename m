From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Wed, 21 Aug 2024 01:22:19 +0000
Message-ID: <328849.rc1724159914@nixpkgs.nixlore.dev>
In-Reply-To: <328849.patch.243856465c71@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev> <328849.patch.243856465c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1724159914
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libzeep/package.nix b/pkgs/by-name/li/libzeep/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildInputs = [ boost date mrc ];
> +
> +  meta = {
> +    homepage = "https://mhekkel.github.io/libzeep";
> +    description = "C++ library for reading and writing XML and creating web, REST and SOAP servers";
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ sigmanificient ];
> +    license = lib.licenses.bsd2;

Wrong license

https://github.com/mhekkel/libzeep/blob/63208a7cd0b73b76e187df91f0ed36104b798d69/LICENSE_1_0.txt
