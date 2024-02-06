From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inotify-info: init at unstable-2024-01-05
Date: Tue, 06 Feb 2024 19:59:09 +0000
Message-ID: <286538.rc1480468805@nixpkgs.nixlore.dev>
In-Reply-To: <286538@nixpkgs.nixlore.dev>
References: <286538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286538#discussion_r1480468805
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -257,6 +257,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - `libass` now uses the native CoreText backend on Darwin, which may fix subtitle rendering issues with `mpv`, `ffmpeg`, etc.
>  
> +- [inotify-info](https://github.com/mikesart/inotify-info), a command-line utility to track inotify watches, was added.
> +

I don't think new packages are meant to go in a changelog
