From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cobang: add support for aarch64-linux
Date: Thu, 01 Aug 2024 23:22:34 +0000
Message-ID: <326368.rc1700996148@nixpkgs.nixlore.dev>
In-Reply-To: <326368.rc1675611347@nixpkgs.nixlore.dev>
References: <326368@nixpkgs.nixlore.dev> <326368.rc1675611347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326368#discussion_r1700996148
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cobang/default.nix b/pkgs/applications/misc/cobang/default.nix
> @@ -99,6 +99,6 @@ buildPythonApplication rec {
>      license = licenses.gpl3Only;
>      maintainers = [ ];

@Aleksanaa 
Okay, I should have fixed the order of the commits (and the commit text there I added myself to the maintainer list)

@superherointj 
I hope everything looks good now
