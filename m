From: "pwnwriter" <pwnwriter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] is-fast: init at 0.1.3
Date: Sat, 08 Mar 2025 00:02:48 +0000
Message-ID: <388004.rc1985860233@nixpkgs.nixlore.dev>
In-Reply-To: <388004.rc1985774299@nixpkgs.nixlore.dev>
References: <388004@nixpkgs.nixlore.dev> <388004.rc1985774299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388004#discussion_r1985860233
X-GitHub-Login: pwnwriter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/is-fast/package.nix b/pkgs/by-name/is/is-fast/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Magic-JD";
> +    repo = "is-fast";
> +    tag = "v${version}";
> +    hash = "sha256-exC9xD0scCa1jYomBCewaLv2kzoxSjHhc75EhEERPR8=";
> +  };
> +
> +  cargoHash = "sha256-BBh0d3pU2TDAVc+gFqB6nMJrrrpjHnpR9tN7YXm2qOo=";

gotchu, should pass now
