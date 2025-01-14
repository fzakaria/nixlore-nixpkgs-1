From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nekoray: 3.26 -> 4.0.1
Date: Tue, 14 Jan 2025 17:23:48 +0000
Message-ID: <368385.rc1915296521@nixpkgs.nixlore.dev>
In-Reply-To: <368385.patch.6e8342f01e99@nixpkgs.nixlore.dev>
References: <368385@nixpkgs.nixlore.dev> <368385.patch.6e8342f01e99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368385#discussion_r1915296521
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
> @@ -3,14 +3,17 @@
>    stdenv,
>    fetchFromGitHub,
>    libsForQt5,

It seems upstream has switched to Qt6. Maybe we should follow this change.
