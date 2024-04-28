From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapcast: 0.27.0 -> 0.28.0; removed patch
Date: Sun, 28 Apr 2024 23:56:58 +0000
Message-ID: <305661.rc1582442069@nixpkgs.nixlore.dev>
In-Reply-To: <305661.rc1582399415@nixpkgs.nixlore.dev>
References: <305661@nixpkgs.nixlore.dev> <305661.rc1582399415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305661#discussion_r1582442069
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/snapcast/default.nix b/pkgs/applications/audio/snapcast/default.nix
> @@ -9,24 +9,15 @@ assert pulseaudioSupport -> libpulseaudio != null;

fixed in https://github.com/NixOS/nixpkgs/pull/305661/commits/5c4361ae2fc982934e13dd30983fdc7764e0a1ca
