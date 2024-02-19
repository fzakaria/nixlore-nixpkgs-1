From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/slskd: refactor and add config file options
Date: Mon, 19 Feb 2024 16:12:37 +0000
Message-ID: <281075.rc1494785661@nixpkgs.nixlore.dev>
In-Reply-To: <281075.rc1494665734@nixpkgs.nixlore.dev>
References: <281075@nixpkgs.nixlore.dev> <281075.rc1494665734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281075#discussion_r1494785661
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -188,6 +188,12 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - The `hardware.pulseaudio` module now sets permission of pulse user home directory to 755 when running in "systemWide" mode. It fixes [issue 114399](https://github.com/NixOS/nixpkgs/issues/114399).
>  
> +- The `services.slskd` has been refactored to include all configuation options in

done
