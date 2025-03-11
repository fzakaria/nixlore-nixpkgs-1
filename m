From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 1.23.0 -> 1.25.1
Date: Tue, 11 Mar 2025 02:39:59 +0000
Message-ID: <388869.rc1988277364@nixpkgs.nixlore.dev>
In-Reply-To: <388869.rc1988276452@nixpkgs.nixlore.dev>
References: <388869@nixpkgs.nixlore.dev> <388869.rc1988276452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388869#discussion_r1988277364
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
> @@ -20,23 +20,24 @@ let
> [...]
>  
>      inherit pubspecLock;
>  
>      gitHashes = {
> -      flutter_shortcuts = "sha256-4nptZ7/tM2W/zylk3rfQzxXgQ6AipFH36gcIb/0RbHo=";
> -      keyboard_shortcuts = "sha256-U74kRujftHPvpMOIqVT0Ph+wi1ocnxNxIFA1krft4Os=";
> +      flutter_shortcuts = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
> +      keyboard_shortcuts = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

oh dang nope I guess they're not needed anymore I'll remove them!
