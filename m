From: "cfergeau" <cfergeau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vfkit: init at 0.5.0
Date: Fri, 26 Apr 2024 08:10:41 +0000
Message-ID: <306438.rc1580649390@nixpkgs.nixlore.dev>
In-Reply-To: <306438.patch.85c9003260c8@nixpkgs.nixlore.dev>
References: <306438@nixpkgs.nixlore.dev> <306438.patch.85c9003260c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306438#discussion_r1580649390
X-GitHub-Login: cfergeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vf/vfkit/package.nix b/pkgs/by-name/vf/vfkit/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  vendorHash = "sha256-TX+vm4FhBaM0WNXA+m7rmaWZR+Lk9f2Z8UJXMd2yzDw=";
> +
> +  subPackages = [ "cmd/vfkit" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/crc-org/vfkit/pkg/cmdline.gitVersion=${src.rev}"

Hopefully not needed if you build from a git clone or from a github tarball.
