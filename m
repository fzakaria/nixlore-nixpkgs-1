From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapcast: 0.27.0 -> 0.28.0; removed patch
Date: Sun, 28 Apr 2024 21:41:32 +0000
Message-ID: <305661.rc1582399415@nixpkgs.nixlore.dev>
In-Reply-To: <305661.patch.5c4361ae2fc9@nixpkgs.nixlore.dev>
References: <305661@nixpkgs.nixlore.dev> <305661.patch.5c4361ae2fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305661#discussion_r1582399415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/snapcast/default.nix b/pkgs/applications/audio/snapcast/default.nix
> @@ -9,24 +9,15 @@ assert pulseaudioSupport -> libpulseaudio != null;

The assert can also be dropped. libpulseaudio is never null unless it is explicitly overwriten to that and then people probably know what they are doing.
