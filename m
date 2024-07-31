From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cobang: add support for aarch64-linux
Date: Wed, 31 Jul 2024 16:52:32 +0000
Message-ID: <326368.rc1698824794@nixpkgs.nixlore.dev>
In-Reply-To: <326368.rc1675611347@nixpkgs.nixlore.dev>
References: <326368@nixpkgs.nixlore.dev> <326368.rc1675611347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326368#discussion_r1698824794
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cobang/default.nix b/pkgs/applications/misc/cobang/default.nix
> @@ -99,6 +99,6 @@ buildPythonApplication rec {
>      license = licenses.gpl3Only;
>      maintainers = [ ];

I will try to add myself (and you) as maintainers, I just need to get myself added to `maintainers/maintainer-list.nix`.
I have made a https://github.com/NixOS/nixpkgs/pull/331326 which I am waiting on
