From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxlr-utility: 1.1.1 -> 1.1.1-unstable-2024-08-06
Date: Thu, 08 Aug 2024 11:10:02 +0000
Message-ID: <332757.rc1709240639@nixpkgs.nixlore.dev>
In-Reply-To: <332757.rc1709004107@nixpkgs.nixlore.dev>
References: <332757@nixpkgs.nixlore.dev> <332757.rc1709004107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332757#discussion_r1709240639
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/goxlr-utility/default.nix b/pkgs/tools/audio/goxlr-utility/default.nix
> @@ -5,34 +5,35 @@
> [...]
>      };
>    };
>  
>    buildInputs = [
>      libpulseaudio
>      dbus
> -    speechd-minimal
> +    speechd

Was thinking about adding a comment about it, but it was only to make it easier to build on NixOS 24.05 as it doesn't have `speechd-minimal`. It still does require using rust from unstable so probably not worth doing the change as it can't be merged to 24.05 anyways.
