From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stduuid: fix cmake version
Date: Sat, 27 Apr 2024 23:30:18 +0000
Message-ID: <307320.rc1581952654@nixpkgs.nixlore.dev>
In-Reply-To: <307320.rc1581917083@nixpkgs.nixlore.dev>
References: <307320@nixpkgs.nixlore.dev> <307320.rc1581917083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307320#discussion_r1581952654
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stduuid/fix-version.patch b/pkgs/development/libraries/stduuid/fix-version.patch
> @@ -0,0 +1,60 @@
> +From c889d9f8b419ced3254ec552c81993bab81fa841 Mon Sep 17 00:00:00 2001

Done:
- I'm not sure of how reliable is the url I used as this is from a PR. Maybe there is a better way to get a `.patch` from a PR in github? This seems like it could break any time if the author update his `master` branch? Or am I missing something?
- I squashed my amended my old commit, this is the convention I understood from the contributing guide is ok?
