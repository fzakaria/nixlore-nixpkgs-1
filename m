From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iosched: exclude loop devices by default; mention in release notes
Date: Sun, 09 Mar 2025 01:28:48 +0000
Message-ID: <385106.rc1986193390@nixpkgs.nixlore.dev>
In-Reply-To: <385106.rc1986175124@nixpkgs.nixlore.dev>
References: <385106@nixpkgs.nixlore.dev> <385106.rc1986175124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385106#discussion_r1986193390
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -87,6 +87,8 @@
>  
>  ## New Modules {#sec-release-24.11-new-modules}
>  
> +- [hardware.block.iosched](options.html#hardware-block-iosched.defaultScheduler) allows configuration of I/O schedulers for block devices.

Oops. Corrected it.
