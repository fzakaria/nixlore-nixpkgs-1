From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tt-flash: init at 3.3.3
Date: Thu, 14 Aug 2025 08:29:01 +0000
Message-ID: <421689.rc2275892501@nixpkgs.nixlore.dev>
In-Reply-To: <421689.r3119540678@nixpkgs.nixlore.dev>
References: <421689@nixpkgs.nixlore.dev> <421689.r3119540678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421689#discussion_r2275892501
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-tools-common/loosen-deps.patch b/pkgs/development/python-modules/tt-tools-common/loosen-deps.patch
> @@ -0,0 +1,50 @@
> +From 6ef07e64132262a40507aeb613c0de3d94b05bfe Mon Sep 17 00:00:00 2001

`pythonRelaxDeps` might be used here too
