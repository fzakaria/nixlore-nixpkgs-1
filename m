From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openinfraquote: init at 1.10.0
Date: Mon, 16 Jun 2025 13:22:51 +0000
Message-ID: <408563.rc2150001699@nixpkgs.nixlore.dev>
In-Reply-To: <408563.rc2145397759@nixpkgs.nixlore.dev>
References: <408563@nixpkgs.nixlore.dev> <408563.rc2145397759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408563#discussion_r2150001699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openinfraquote-bin/package.nix b/pkgs/by-name/op/openinfraquote-bin/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      };
> +      sha256 = selectSystem {
> +        aarch64-linux = "sha256-u1SnjhyPP0Wj6P12Ns19K2yVIN+9Il5eYeXPOtXYHFc=";
> +        x86_64-darwin = "sha256-O8oZOWLj83WcjUAuNS8WoUgYEkOMdB7uocZD7vMVIhw=";
> +        x86_64-linux = "sha256-27Ceina/cB4+WMwQbawmSWq5i3CL267IpwQkN0onJw0";
> +      };
> +    in
> +    fetchurl {

1. That's not an argument
2. Ah, if they use some custom build system we do not properly support we can do it like this.
