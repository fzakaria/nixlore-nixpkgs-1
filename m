From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Thu, 27 Feb 2025 17:40:00 +0000
Message-ID: <384099.rc1974062871@nixpkgs.nixlore.dev>
In-Reply-To: <384099.rc1972502813@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev> <384099.rc1972502813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#discussion_r1974062871
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nurl/package.nix b/pkgs/by-name/nu/nurl/package.nix
> @@ -47,7 +47,7 @@ rustPlatform.buildRustPackage rec {
>          lib.makeBinPath [

I agree, but that's out of scope for this PR. Please open a PR with the suggested change and I'll approve it.
