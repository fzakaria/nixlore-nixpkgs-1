From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanovna-qt: 20200403 -> 20200507
Date: Fri, 20 Dec 2024 13:56:57 +0000
Message-ID: <366826.rc1893971035@nixpkgs.nixlore.dev>
In-Reply-To: <366826.patch.966d6bed00ed@nixpkgs.nixlore.dev>
References: <366826@nixpkgs.nixlore.dev> <366826.patch.966d6bed00ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366826#discussion_r1893971035
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanovna-qt/package.nix b/pkgs/by-name/na/nanovna-qt/package.nix
> @@ -12,13 +12,13 @@
>  stdenv.mkDerivation rec {
>    pname = "nanovna-qt";
>    # 20200507 dropped support for NanoVNA V2.2

20200507 dropped support for NanoVNA V2.2, the most widely used model. We could add later versions if someone needs, but only as separated packages (e.g. `nanovna-qt_20200507`), not updating it.
