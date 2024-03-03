From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Sun, 03 Mar 2024 00:24:11 +0000
Message-ID: <292472.rc1510117734@nixpkgs.nixlore.dev>
In-Reply-To: <292472.patch.8612ed1ee9be@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.patch.8612ed1ee9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1510117734
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -361,6 +361,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - The `hardware.pulseaudio` module now sets permission of pulse user home directory to 755 when running in "systemWide" mode. It fixes [issue 114399](https://github.com/NixOS/nixpkgs/issues/114399).
>  
> +- The `services.networkmanager.extraConfig` option was changed to use the ini type instead of using a multiline string, this is a breaking change.

Isn't this the type of config we call "settings" now? Any reason we're not using that name here?
