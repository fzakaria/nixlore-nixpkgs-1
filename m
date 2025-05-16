From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] f2: 2.0.3 -> 2.1.1
Date: Fri, 16 May 2025 11:26:14 +0000
Message-ID: <407252.rc2092866754@nixpkgs.nixlore.dev>
In-Reply-To: <407252.patch.74453f2ad0db@nixpkgs.nixlore.dev>
References: <407252@nixpkgs.nixlore.dev> <407252.patch.74453f2ad0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407252#discussion_r2092866754
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/f2/f2/package.nix b/pkgs/by-name/f2/f2/package.nix
> @@ -4,23 +4,23 @@
> [...]
> -  vendorHash = "sha256-xKw9shfAtRjD0f4BGALM5VPjGOaYz1IqXWcctHcV/p8=";
> +  vendorHash = "sha256-xeylGT32bGMJjGdpQQH8DBpqxtvMxpqSEsLPbeoUzl4=";
>  
>    ldflags = [
>      "-s"
>      "-w"
> -    "-X=main.Version=${version}"
> +    "-X=github.com/ayoisaiah/f2/v2/app.VersionString=${finalAttrs.version}"

https://github.com/ayoisaiah/f2/blob/b9fff2a836293260c33cb4a356c85735abe65e92/.goreleaser.yml#L27
