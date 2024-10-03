From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland, wayland-scanner: drop mainProgram
Date: Thu, 03 Oct 2024 10:36:48 +0000
Message-ID: <346084.rc1786001696@nixpkgs.nixlore.dev>
In-Reply-To: <346084.rc1785921414@nixpkgs.nixlore.dev>
References: <346084@nixpkgs.nixlore.dev> <346084.rc1785921414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346084#discussion_r1786001696
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/scanner.nix b/pkgs/development/libraries/wayland/scanner.nix
> @@ -42,7 +42,6 @@ stdenv.mkDerivation {
>  
>    meta = with lib; {
>      inherit (wayland.meta) homepage license maintainers;
> -    mainProgram = "wayland-scanner";

sounds like that should be fixed in upstream `nix` then.
