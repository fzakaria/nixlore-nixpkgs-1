From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iosched: exclude loop devices by default; mention in release notes
Date: Sat, 08 Mar 2025 23:26:16 +0000
Message-ID: <385106.rc1986175124@nixpkgs.nixlore.dev>
In-Reply-To: <385106.patch.901b87f8fd4d@nixpkgs.nixlore.dev>
References: <385106@nixpkgs.nixlore.dev> <385106.patch.901b87f8fd4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385106#discussion_r1986175124
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -87,6 +87,8 @@
>  
>  ## New Modules {#sec-release-24.11-new-modules}
>  
> +- [hardware.block.iosched](options.html#hardware-block-iosched.defaultScheduler) allows configuration of I/O schedulers for block devices.

Isn't it just `hardware.block`? According to the module below `hardware.block.iosched` doesn't exist.
