From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Sun, 27 Oct 2024 17:36:57 +0000
Message-ID: <341058.rc1818147660@nixpkgs.nixlore.dev>
In-Reply-To: <341058.rc1818147017@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev> <341058.rc1818147017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#discussion_r1818147660
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -312,7 +312,7 @@ in rec {
>          [ configuration
>            versionModule
>            ./maintainers/scripts/ec2/amazon-image.nix
> -          ({ ... }: { amazonImage.sizeMB = "auto"; })
> +          ({ ... }: { amazonImage.virtualisation.diskSize = "auto"; })

Ah this one doesn't block the channel. but still we should fix it :D
