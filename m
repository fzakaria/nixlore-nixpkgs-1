From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crow: init at 1.2
Date: Sat, 12 Oct 2024 19:53:00 +0000
Message-ID: <348112.rc1797767999@nixpkgs.nixlore.dev>
In-Reply-To: <348112.patch.5d2a2c808968@nixpkgs.nixlore.dev>
References: <348112@nixpkgs.nixlore.dev> <348112.patch.5d2a2c808968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348112#discussion_r1797767999
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow/package.nix b/pkgs/by-name/cr/crow/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  stdenv,
> +  runCommand,

Remove this if this is not used
