From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlama: 0.1.30 -> 0.1.36
Date: Fri, 16 May 2025 18:30:22 +0000
Message-ID: <407553.rc2093511542@nixpkgs.nixlore.dev>
In-Reply-To: <407553.rc2093264104@nixpkgs.nixlore.dev>
References: <407553@nixpkgs.nixlore.dev> <407553.rc2093264104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407553#discussion_r2093511542
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rlama/package.nix b/pkgs/by-name/rl/rlama/package.nix
> @@ -37,25 +38,29 @@ buildGoModule rec {
> [...]
>      wrapProgram $out/bin/rlama \
>        --prefix PATH : ${
>          lib.makeBinPath [
>            poppler-utils
>            tesseract
>            catdoc
> +          unrtf
> +          python3

I had added python for a test.
