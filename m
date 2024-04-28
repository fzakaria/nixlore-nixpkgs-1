From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stduuid: fix cmake version
Date: Sun, 28 Apr 2024 00:56:28 +0000
Message-ID: <307320.rc1581982377@nixpkgs.nixlore.dev>
In-Reply-To: <307320.rc1581917083@nixpkgs.nixlore.dev>
References: <307320@nixpkgs.nixlore.dev> <307320.rc1581917083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307320#discussion_r1581982377
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stduuid/fix-version.patch b/pkgs/development/libraries/stduuid/fix-version.patch
> @@ -0,0 +1,60 @@
> +From c889d9f8b419ced3254ec552c81993bab81fa841 Mon Sep 17 00:00:00 2001

Use the long format with git hash.
