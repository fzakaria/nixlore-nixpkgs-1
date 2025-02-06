From: "hexadecimalDinosaur" <hexadecimalDinosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: build from source
Date: Thu, 06 Feb 2025 17:41:58 +0000
Message-ID: <369346.rc1945166802@nixpkgs.nixlore.dev>
In-Reply-To: <369346.patch.1ede86c7a314@nixpkgs.nixlore.dev>
References: <369346@nixpkgs.nixlore.dev> <369346.patch.1ede86c7a314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369346#discussion_r1945166802
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/tantivy-go/default.nix b/pkgs/by-name/an/anytype/tantivy-go/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "anyproto";
> +    repo = "tantivy-go";
> +    tag = "v${version}";
> +    hash = "sha256-IlGtyTjOAvmrbgmvy4NelTOgOWopxNta3INq2QcMEqY=";
> +  };
> +
> +  cargoHash = "sha256-2fprQHpepF6n+aovq3U4JQue7xmTDUZMnzDLEgc7ock=";

might have a cargoHash mismatch
