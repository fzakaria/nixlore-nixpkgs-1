From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] exfetch: init at 1.3.5
Date: Wed, 08 Jul 2026 19:50:29 +0000
Message-ID: <420636.rc3546843138@nixpkgs.nixlore.dev>
In-Reply-To: <420636.patch.2c110d752014@nixpkgs.nixlore.dev>
References: <420636@nixpkgs.nixlore.dev> <420636.patch.2c110d752014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420636#discussion_r3546843138
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exfetch/package.nix b/pkgs/by-name/ex/exfetch/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "exfetch";
> +  version = "1.7";
> +
> +  src = fetchFromCodeberg {
> +    owner = "Izder456";
> +    repo = "exfetch";
> +    tag = version;
> +    hash = "sha256-Dw6NQBcPNpmLWClJ3uPBPPOF5WBMULAn2vEIl4ewkec=";

not enough to change version alone, you must regenerate the hash as well (empty the string, build PACKAGE.src and put the new hash in)
