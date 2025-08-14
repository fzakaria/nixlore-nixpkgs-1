From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tt-flash: init at 3.3.3
Date: Thu, 14 Aug 2025 08:22:15 +0000
Message-ID: <421689.rc2275856860@nixpkgs.nixlore.dev>
In-Reply-To: <421689@nixpkgs.nixlore.dev>
References: <421689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421689#discussion_r2275856860
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-flash/bump-pyyaml.patch b/pkgs/development/python-modules/tt-flash/bump-pyyaml.patch
> @@ -0,0 +1,23 @@
> +From 1c5d502c4c4f35858952ced2954e87e20c134a9c Mon Sep 17 00:00:00 2001

Can we use `pythonRelaxDeps = [ "pyyaml" ];` for that?
