From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cobang: add support for aarch64-linux
Date: Thu, 01 Aug 2024 12:42:48 +0000
Message-ID: <326368.rc1700075022@nixpkgs.nixlore.dev>
In-Reply-To: <326368.rc1675611347@nixpkgs.nixlore.dev>
References: <326368@nixpkgs.nixlore.dev> <326368.rc1675611347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326368#discussion_r1700075022
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cobang/default.nix b/pkgs/applications/misc/cobang/default.nix
> @@ -99,6 +99,6 @@ buildPythonApplication rec {
>      license = licenses.gpl3Only;
>      maintainers = [ ];

@superherointj thanks for the link (I will read it in more details and may have follow-up questions), I think that there probably should be a link to the conventions in the document
https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
Because it was there I reading about how to add myself as an maintainer.
