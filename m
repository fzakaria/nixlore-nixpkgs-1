From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: add findcrypt extension
Date: Sat, 21 Sep 2024 09:02:34 +0000
Message-ID: <343256.rc1769514440@nixpkgs.nixlore.dev>
In-Reply-To: <343256.patch.a8fe9a45aebc@nixpkgs.nixlore.dev>
References: <343256@nixpkgs.nixlore.dev> <343256.patch.a8fe9a45aebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343256#discussion_r1769514440
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/findcrypt/default.nix b/pkgs/tools/security/ghidra/extensions/findcrypt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildGhidraExtension {
> +  pname = "findcrypt";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "antoniovazquezblanco";
> +    repo = "GhidraFindcrypt";
> +    rev = "v${version}";

Iirc I was told that the Rev should be a string literal. I think this is related to the auto update bot that generates PRs when a new version gets released.
