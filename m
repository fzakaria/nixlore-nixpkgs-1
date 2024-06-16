From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BeatSaberModManager: rename to beatsabermodmanager
Date: Sun, 16 Jun 2024 18:21:37 +0000
Message-ID: <320223.rc1641941116@nixpkgs.nixlore.dev>
In-Reply-To: <320223.rc1641917536@nixpkgs.nixlore.dev>
References: <320223@nixpkgs.nixlore.dev> <320223.rc1641917536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320223#discussion_r1641941116
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beatsabermodmanager/package.nix b/pkgs/by-name/be/beatsabermodmanager/package.nix
> @@ -18,12 +18,12 @@
>  }:
>  
>  buildDotnetModule rec {
> -  pname = "BeatSaberModManager";
> +  pname = "beatsabermodmanager";

pname must not contain uppercase letters, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming.
