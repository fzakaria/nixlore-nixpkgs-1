From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdrop: init at 0.2.4
Date: Wed, 06 Dec 2023 02:16:30 +0000
Message-ID: <271613.rc1416569506@nixpkgs.nixlore.dev>
In-Reply-To: <271613.patch.fb95efda8e00@nixpkgs.nixlore.dev>
References: <271613@nixpkgs.nixlore.dev> <271613.patch.fb95efda8e00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271613#discussion_r1416569506
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdrop/package.nix b/pkgs/by-name/hd/hdrop/package.nix
> @@ -0,0 +1,52 @@
> +{
> +  lib,

This style doesn't seem to match the style used in most packages.
