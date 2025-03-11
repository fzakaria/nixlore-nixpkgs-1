From: "0xTheFr34k" <0xTheFr34k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 4.3.9 -> 4.3.10
Date: Tue, 11 Mar 2025 20:35:44 +0000
Message-ID: <389069.rc1990092570@nixpkgs.nixlore.dev>
In-Reply-To: <389069.rc1990090159@nixpkgs.nixlore.dev>
References: <389069@nixpkgs.nixlore.dev> <389069.rc1990090159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389069#discussion_r1990092570
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
> @@ -46,6 +55,7 @@ python3.pkgs.buildPythonApplication rec {
>      maintainers = with maintainers; [
>        _0b11stan
>        charB66
> +      0xthefr34k

i tried to add my self but its fails due the my username starts with 0 so i'll change it in the new commit to _0x
