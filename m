From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bwa-mem2: fix compilation issue
Date: Tue, 11 Feb 2025 22:55:54 +0000
Message-ID: <380725.rc1951722402@nixpkgs.nixlore.dev>
In-Reply-To: <380725.patch.6fc6d7e8ed57@nixpkgs.nixlore.dev>
References: <380725@nixpkgs.nixlore.dev> <380725.patch.6fc6d7e8ed57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380725#discussion_r1951722402
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bw/bwa-mem2/package.nix b/pkgs/by-name/bw/bwa-mem2/package.nix
> @@ -67,6 +91,6 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://github.com/bwa-mem2/bwa-mem2/";
>      changelog = "https://github.com/bwa-mem2/bwa-mem2/blob/${finalAttrs.src.rev}/NEWS.md";
>      platforms = platforms.x86_64;
> -    maintainers = with maintainers; [ alxsimon ];
> +    maintainers = with maintainers; [ apraga ];

The addition/removal of maintainers should happen in a separate commit.
