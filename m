From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: add findcrypt extension
Date: Fri, 20 Sep 2024 12:36:57 +0000
Message-ID: <343256.rc1768549549@nixpkgs.nixlore.dev>
In-Reply-To: <343256.rc1768540015@nixpkgs.nixlore.dev>
References: <343256@nixpkgs.nixlore.dev> <343256.rc1768540015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343256#discussion_r1768549549
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/findcrypt/default.nix b/pkgs/tools/security/ghidra/extensions/findcrypt/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-FSRuZtVEErEo4z134XRSsYcIccs/F41R2ydnBy+992o=";
> +  };
> +
> +  meta = {
> +    description = "Ghidra analysis plugin to locate cryptographic constants";
> +    homepage = "https://github.com/antoniovazquezblanco/GhidraFindcrypt";
> +    downloadPage = "https://github.com/antoniovazquezblanco/GhidraFindcrypt/releases/tag/v3.0.1";

Added :+1:
