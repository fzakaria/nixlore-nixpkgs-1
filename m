From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Include all NixOS systemd tests in the package's test output
Date: Tue, 21 Jan 2025 14:41:00 +0000
Message-ID: <375480.rc1923852543@nixpkgs.nixlore.dev>
In-Reply-To: <375480.patch.8c94abc70ba0@nixpkgs.nixlore.dev>
References: <375480@nixpkgs.nixlore.dev> <375480.patch.8c94abc70ba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375480#discussion_r1923852543
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -880,10 +880,66 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      tests = {
>        inherit (nixosTests)
> +        fsck-systemd-stage-1
> +        hibernate-systemd-stage-1
>          switchTest
> +        systemd
> +        systemd-analyze
> +        systemd-binfmt

this is an attrset not a derivation
