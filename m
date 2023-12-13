From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plasmahud: fix runtime errors and other cleanup
Date: Wed, 13 Dec 2023 11:11:05 +0000
Message-ID: <271479.rc1425203816@nixpkgs.nixlore.dev>
In-Reply-To: <271479.rc1424498839@nixpkgs.nixlore.dev>
References: <271479@nixpkgs.nixlore.dev> <271479.rc1424498839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271479#discussion_r1425203816
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/plasma-hud/default.nix b/pkgs/misc/plasma-hud/default.nix
> @@ -1,42 +1,54 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Zren";
> -    repo = pname;
> +    repo = "plasma-hud";
>      rev = version;
> -    sha256 = "19vlc156jfdamw7q1pc78fmlf0h3sff5ar3di9j316vbb60js16l";
> +    hash = "sha256-1AQtgVlrmzBkim1kVZzTAwJHq0OH3YAPr6o5aUpgdKc=";

Sorry, I clearly shouldn't review while having a migraine: I entirely missed the multiple commits  >_>'
