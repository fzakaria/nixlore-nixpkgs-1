From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: add findcrypt extension
Date: Sat, 21 Sep 2024 17:34:59 +0000
Message-ID: <343256.rc1769624674@nixpkgs.nixlore.dev>
In-Reply-To: <343256.rc1769514440@nixpkgs.nixlore.dev>
References: <343256@nixpkgs.nixlore.dev> <343256.rc1769514440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343256#discussion_r1769624674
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

Turns out I remembered it [the wrong way around](https://github.com/NixOS/nixpkgs/pull/315672#discussion_r1699211138) 
sorry for the useless comment, it was a drive-by review from my phone and I couldn't check.
