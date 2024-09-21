From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: add findcrypt extension
Date: Sat, 21 Sep 2024 10:55:26 +0000
Message-ID: <343256.rc1769532581@nixpkgs.nixlore.dev>
In-Reply-To: <343256.rc1769514440@nixpkgs.nixlore.dev>
References: <343256@nixpkgs.nixlore.dev> <343256.rc1769514440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343256#discussion_r1769532581
X-GitHub-Login: h7x4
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

I don't think I've ever seen this recommendation before. I know rev is usually set as a string literal when you're working with unstable versions, but I'd love to know more about this, and maybe even add it to https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#sources. Do you happen to remember where you got it from?
