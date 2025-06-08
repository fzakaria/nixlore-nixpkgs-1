From: "andrew-field" <andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alterware-launcher: init at 0.11.2
Date: Sun, 08 Jun 2025 15:24:18 +0000
Message-ID: <392449.rc2134738375@nixpkgs.nixlore.dev>
In-Reply-To: <392449.rc2134672309@nixpkgs.nixlore.dev>
References: <392449@nixpkgs.nixlore.dev> <392449.rc2134672309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392449#discussion_r2134738375
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alterware-launcher/package.nix b/pkgs/by-name/al/alterware-launcher/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "alterware-launcher";
> +  version = "0.10.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "mxve";
> +    repo = "alterware-launcher";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "1sqh40jhdcbd5nr8lzjqkj4zdg9r2l5cfda3cv6dhwx46qm180gd";

Thanks!
