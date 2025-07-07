From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdu: 5.30.1 -> 5.31.0
Date: Mon, 07 Jul 2025 20:14:35 +0000
Message-ID: <422405.rc2190939118@nixpkgs.nixlore.dev>
In-Reply-To: <422405.rc2186047938@nixpkgs.nixlore.dev>
References: <422405@nixpkgs.nixlore.dev> <422405.rc2186047938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422405#discussion_r2190939118
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdu/package.nix b/pkgs/by-name/gd/gdu/package.nix
> @@ -43,6 +43,7 @@ buildGoModule rec {
>    checkFlags = [
>      # https://github.com/dundee/gdu/issues/371
>      "-skip=TestStoredAnalyzer"
> +    "-skip=TestAnalyzePathWithIgnoring"

Doesn't seems to work for me.
