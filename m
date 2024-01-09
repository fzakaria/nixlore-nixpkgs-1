From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2023.12.35 -> 2024.1.11 rebrand from rtx
Date: Tue, 09 Jan 2024 10:54:27 +0000
Message-ID: <279158.rc1445937119@nixpkgs.nixlore.dev>
In-Reply-To: <279158.rc1445926983@nixpkgs.nixlore.dev>
References: <279158@nixpkgs.nixlore.dev> <279158.rc1445926983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279158#discussion_r1445937119
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -895,6 +895,7 @@ mapAliases ({
>    rr-unstable = rr; # Added 2022-09-17
>    rtl8723bs-firmware = throw "rtl8723bs-firmware was added in mainline kernel version 4.12"; # Added 2023-07-03
>    rtsp-simple-server = throw "rtsp-simple-server is rebranded as mediamtx, including default config path update"; # Added 2023-04-11
> +  rtx = throw "rtx was rebranded to mise"; # Added 2024-01-05

updated

should be drop it in most cases. My main worry was that binary name changed so it may be confusing for someone, but other than that it's safe to just alias rtx to mise.
