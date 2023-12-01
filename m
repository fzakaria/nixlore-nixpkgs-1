From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trigger-control: unstable-2023-06-18 -> 1.5.1
Date: Fri, 01 Dec 2023 03:21:12 +0000
Message-ID: <271340.rc1411557251@nixpkgs.nixlore.dev>
In-Reply-To: <271340.patch.be94fe030857@nixpkgs.nixlore.dev>
References: <271340@nixpkgs.nixlore.dev> <271340.patch.be94fe030857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271340#discussion_r1411557251
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trigger-control/package.nix b/pkgs/by-name/tr/trigger-control/package.nix
> @@ -66,4 +70,4 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ azuwis ];
>      platforms = platforms.all;

`mainProgram = "trigger-control";`
