From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayprompt: init at 0.1.2
Date: Mon, 02 Sep 2024 19:11:05 +0000
Message-ID: <337376.rc1741208712@nixpkgs.nixlore.dev>
In-Reply-To: <337376.rc1741178606@nixpkgs.nixlore.dev>
References: <337376@nixpkgs.nixlore.dev> <337376.rc1741178606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337376#discussion_r1741208712
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayprompt/build.zig.zon.nix b/pkgs/by-name/wa/wayprompt/build.zig.zon.nix
> @@ -0,0 +1,48 @@
> [...]
> +{ linkFarm, fetchzip }:
> +
> +linkFarm "zig-packages" [
> +  {
> +    name = "12201bbf05e1fb73323a9b13d2599dc4bf82851e6d328d7523a1af5b861a87edf286";
> +    path = fetchzip {
> +      url = "https://git.sr.ht/~leon_plickat/zig-ini/archive/879c74a3a801d49fa34343aebd55a22f591899b3.tar.gz";
> +      hash = "sha256-in7abjMSWtnmrri2tbTJW2WVL4ZLrKkTT8Bxy8njJT4=";

> Did you fill these in automatically?
> 
> I'm hitting this [nix-community/zon2nix#23](https://github.com/nix-community/zon2nix/issues/23)

No, I was also hitting the same, that's why I didn't put an update script in automation. I manually filled those empty hashes.
