From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [python] fix 3.13 support for pylsp and dev tools
Date: Wed, 01 Jan 2025 01:17:35 +0000
Message-ID: <369668.rc1900303765@nixpkgs.nixlore.dev>
In-Reply-To: <369668.patch.2b05b25c3d55@nixpkgs.nixlore.dev>
References: <369668@nixpkgs.nixlore.dev> <369668.patch.2b05b25c3d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369668#discussion_r1900303765
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rope/default.nix b/pkgs/development/python-modules/rope/default.nix
> @@ -5,6 +5,7 @@
>    pytoolconfig,

Replace `rev`  by `tag` in `src`.
