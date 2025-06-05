From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikiman: package sources
Date: Thu, 05 Jun 2025 22:06:49 +0000
Message-ID: <414346.rc2130607837@nixpkgs.nixlore.dev>
In-Reply-To: <414346.patch.aa9a75dda6cb@nixpkgs.nixlore.dev>
References: <414346@nixpkgs.nixlore.dev> <414346.patch.aa9a75dda6cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414346#discussion_r2130607837
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wikiman/fix-paths.patch b/pkgs/by-name/wi/wikiman/fix-paths.patch
> @@ -1,44 +1,15 @@
> [...]
> --					>&2 echo 'warning: unsupported installation path, using fallback for BSD' ;
> --					conf_sys_usr='/usr/local';
> --					conf_sys_etc='/usr/local/etc';;
> --				*)
> +@@ -78,8 +78,8 @@ init() {
> + 					conf_sys_usr='/usr/local';
> + 					conf_sys_etc='/usr/local/etc';;
> + 				*)

I know this is the patch's context, but this way `wikiman` will still look in an FHS path for its sources, no? Or do I not understand the script at hand? (glanced over it sorry, but those paths look pretty absolute to me)
