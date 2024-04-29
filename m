From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stduuid: fix cmake version
Date: Mon, 29 Apr 2024 07:38:42 +0000
Message-ID: <307320.rc1582649104@nixpkgs.nixlore.dev>
In-Reply-To: <307320.rc1581917083@nixpkgs.nixlore.dev>
References: <307320@nixpkgs.nixlore.dev> <307320.rc1581917083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307320#discussion_r1582649104
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stduuid/fix-version.patch b/pkgs/development/libraries/stduuid/fix-version.patch
> @@ -0,0 +1,60 @@
> +From c889d9f8b419ced3254ec552c81993bab81fa841 Mon Sep 17 00:00:00 2001

Because the fixed commits are in the `master` branch of not the upstream repo, I copied the patch to my own fork on its dedicated branch and referenced that: https://github.com/OlivierLDff/stduuid/commits/fix-version-1.2.3-cmake/

I'm unsure what the github retention policy, so if the pull request author force pushed his master branch at least everything should still be there. It seems github would have kept the orphan commit accessible by sha, but this is unclear. Tell me if you want me to reference the 2 original commit instead the one in the branch of my fork.
