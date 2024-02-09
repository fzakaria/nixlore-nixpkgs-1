From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcbeautify: init at 1.4.0
Date: Fri, 09 Feb 2024 14:08:51 +0000
Message-ID: <286284.rc1484369348@nixpkgs.nixlore.dev>
In-Reply-To: <286284.rc1483659202@nixpkgs.nixlore.dev>
References: <286284@nixpkgs.nixlore.dev> <286284.rc1483659202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286284#discussion_r1484369348
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbeautify/package.nix b/pkgs/by-name/xc/xcbeautify/package.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchurl, unzip, lib }:

> lib should be the first argument, other arguments should come in the order they appear in the body of the file

This paragraph was removed from docs.

One per line is nice since it makes diffs more readable.
