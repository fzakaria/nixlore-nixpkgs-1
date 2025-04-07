From: "headblockhead" <headblockhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librespot: add withMDNS + withDNS-SD arguments
Date: Mon, 07 Apr 2025 17:31:51 +0000
Message-ID: <396637.rc2031697894@nixpkgs.nixlore.dev>
In-Reply-To: <396637.patch.fa56896456dd@nixpkgs.nixlore.dev>
References: <396637@nixpkgs.nixlore.dev> <396637.patch.fa56896456dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396637#discussion_r2031697894
X-GitHub-Login: headblockhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/librespot/default.nix b/pkgs/applications/audio/librespot/default.nix
> @@ -15,6 +15,7 @@
>    libpulseaudio,
>    withRodio ? true,
>    withAvahi ? false,
> +  withLibMdns ? true,

```suggestion
  withMDNS ? true,
```
