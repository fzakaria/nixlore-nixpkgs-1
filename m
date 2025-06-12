From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/sysfs: init module
Date: Thu, 12 Jun 2025 14:09:11 +0000
Message-ID: <391329.rc2142873890@nixpkgs.nixlore.dev>
In-Reply-To: <391329.r2921382113@nixpkgs.nixlore.dev>
References: <391329@nixpkgs.nixlore.dev> <391329.r2921382113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391329#discussion_r2142873890
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -74,6 +74,8 @@
>  
>  - [MaryTTS](https://github.com/marytts/marytts), an open-source, multilingual text-to-speech synthesis system written in pure Java. Available as [services.marytts](options.html#opt-services.marytts).
>  
> +- [boot.kernel.sysfs](options.html#opt-boot.kernel.sysfs) allows setting of sysfs attributes.

Maybe want to move this to the 25.11 release notes
