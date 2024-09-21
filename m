From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Sat, 21 Sep 2024 08:20:08 +0000
Message-ID: <337953.rc1769508594@nixpkgs.nixlore.dev>
In-Reply-To: <337953.rc1769452751@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.rc1769452751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1769508594
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zulip-emoji-mapping/default.nix b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  python3Packages,

The default version (currently python312) is used unless overriden. The update cycle is as follows, basically the version is updated after the release of xx.05.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#cpython-update-schedule-python-cpython-update-schedule

That is, the latest version python313 will be released soon, but until nixos 25.05 is released, python3Packages will be an alias for python312Packages.
