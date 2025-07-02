From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] homebox: 0.19.0 -> 0.20.2
Date: Wed, 02 Jul 2025 07:36:52 +0000
Message-ID: <421105.rc2179346555@nixpkgs.nixlore.dev>
In-Reply-To: <421105.patch.c90112d30421@nixpkgs.nixlore.dev>
References: <421105@nixpkgs.nixlore.dev> <421105.patch.c90112d30421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421105#discussion_r2179346555
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
> @@ -64,12 +64,16 @@ buildGo123Module {
> [...]
>    ldflags = [
>      "-s"
>      "-w"
>      "-extldflags=-static"
> -    "-X main.version=${version}"
> -    "-X main.commit=${version}"
> +    "-X main.version=v${version}"
> +    "-X main.commit=v${version}"

Is this matching upstream?
