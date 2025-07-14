From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.100.1 -> 1.101.2
Date: Mon, 14 Jul 2025 16:30:27 +0000
Message-ID: <424639.rc2205340097@nixpkgs.nixlore.dev>
In-Reply-To: <424639.rc2204695952@nixpkgs.nixlore.dev>
References: <424639@nixpkgs.nixlore.dev> <424639.rc2204695952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424639#discussion_r2205340097
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -17,18 +17,18 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "n8n";
> -  version = "1.100.1";
> +  version = "1.101.2";

I don't have a mac. 
Understood about the queuing process, that's fair enough.
 
Maybe we can close this PR #424639 then ? Else I'll have a conflict issue with mine once it gets merged.
