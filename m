From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] ffmpeg_4: almost drop
Date: Thu, 22 Aug 2024 10:44:48 +0000
Message-ID: <336401.rc1726820277@nixpkgs.nixlore.dev>
In-Reply-To: <336401.patch.d62b72d4ee9d@nixpkgs.nixlore.dev>
References: <336401@nixpkgs.nixlore.dev> <336401.patch.d62b72d4ee9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336401#discussion_r1726820277
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/ffmpegthumbs.nix b/pkgs/applications/kde/ffmpegthumbs.nix
> @@ -1,7 +1,7 @@
>  {

nit: this is libsForQt5.ffmpegthumbs, not kdePackages.ffmpegthumbs.
