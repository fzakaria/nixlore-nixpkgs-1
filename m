From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymapp: 1.2.1 -> 1.3.0
Date: Tue, 09 Jul 2024 18:08:39 +0000
Message-ID: <325903.rc1670962311@nixpkgs.nixlore.dev>
In-Reply-To: <325903.patch.e70ed1056a4d@nixpkgs.nixlore.dev>
References: <325903@nixpkgs.nixlore.dev> <325903.patch.e70ed1056a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325903#discussion_r1670962311
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keymapp/package.nix b/pkgs/by-name/ke/keymapp/package.nix
> @@ -7,7 +7,6 @@
>    libusb1,
>    libsoup_3,
>    webkitgtk_4_1,
> -  writeShellScript,

that was unused before.
