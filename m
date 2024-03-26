From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Tue, 26 Mar 2024 13:12:54 +0000
Message-ID: <296361.rc1539201655@nixpkgs.nixlore.dev>
In-Reply-To: <296361.rc1538166632@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.rc1538166632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1539201655
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -465,3 +465,5 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - `documentation.man.mandoc` now by default uses `MANPATH` to set the directories where mandoc will search for manual pages.
>    This enables mandoc to find manual pages in Nix profiles. To set the manual search paths via the `mandoc.conf` configuration file like before, use `documentation.man.mandoc.settings.manpath` instead.
> +
> +- A new module `services.workout-tracker` has been added for [Workout-tracker](https://github.com/jovandeginste/workout-tracker) service.

Sorry I don't understand what you mean here. This entry is the last in file, which headline are you referring to?
