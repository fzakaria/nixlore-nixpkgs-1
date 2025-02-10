From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qimgv: 1.0.3-alpha -> 1.0.3-unstable-2024-10-11
Date: Mon, 10 Feb 2025 07:26:21 +0000
Message-ID: <366375.rc1948512543@nixpkgs.nixlore.dev>
In-Reply-To: <366375.patch.605a7ee46b79@nixpkgs.nixlore.dev>
References: <366375@nixpkgs.nixlore.dev> <366375.patch.605a7ee46b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366375#discussion_r1948512543
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qimgv/default.nix b/pkgs/applications/graphics/qimgv/default.nix
> @@ -2,27 +2,25 @@
> [...]
>    lib,
>    fetchFromGitHub,
> -
>    cmake,
>    pkg-config,
> -
>    exiv2,
>    mpv,

It looks to me like those empty lines were separating libs vs build tools vs dependencies. So why remove that distinction?
