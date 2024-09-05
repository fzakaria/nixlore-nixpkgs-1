From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: switch to `switch-to-configuration-ng` by default
Date: Thu, 05 Sep 2024 08:04:34 +0000
Message-ID: <339727.rc1745002178@nixpkgs.nixlore.dev>
In-Reply-To: <339727.patch.56dea6da87ac@nixpkgs.nixlore.dev>
References: <339727@nixpkgs.nixlore.dev> <339727.patch.56dea6da87ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339727#discussion_r1745002178
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
> @@ -29,23 +25,17 @@ in
>  
>      enableNg = lib.mkOption {

Not really important but worth mentioning: The most elegant option would probably be an `enum [ "perl" "rust" ]` similar to what we do for dbus https://github.com/NixOS/nixpkgs/blob/14efd10316e1c15a1139f8d22f898b7a0f797930/nixos/modules/services/system/dbus.nix#L41
