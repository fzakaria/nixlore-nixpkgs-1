From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Mon, 15 Apr 2024 18:02:31 +0000
Message-ID: <303846.rc1566239418@nixpkgs.nixlore.dev>
In-Reply-To: <303846.patch.d9b487ae609a@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev> <303846.patch.d9b487ae609a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#discussion_r1566239418
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -37,6 +38,10 @@ python3.pkgs.buildPythonApplication rec {
>      hidapi=${ hidapi }/lib/

Can you please move the comment above `postPatch` into this block, so it's at the same level as your new comment?
