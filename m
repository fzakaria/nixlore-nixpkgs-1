From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio-full: fix changelog ordering
Date: Sun, 16 Jun 2024 07:04:26 +0000
Message-ID: <320194.rc1641644036@nixpkgs.nixlore.dev>
In-Reply-To: <320194.rc1641643900@nixpkgs.nixlore.dev>
References: <320194@nixpkgs.nixlore.dev> <320194.rc1641643900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320194#discussion_r1641644036
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -534,10 +534,6 @@ Use `services.pipewire.extraConfig` or `services.pipewire.configPackages` for Pi
>    - to get previous behaviour of upstream defaults, set it to `null`
>    - default value has changed from `[]` to `null`, in order to preserve default behaviour
>  
> -- `androidenv.androidPkgs_9_0` has been removed, and replaced with `androidenv.androidPkgs` for a more complete Android SDK including support for Android 9 and later.
> -
> -- `gtest` package has been updated past v1.13.0, which requires C++14 or higher.

That gtest line was actually added by #315233. I was in the process of cleaning it up and rebasing the commit when it was merged :no_mouth:
