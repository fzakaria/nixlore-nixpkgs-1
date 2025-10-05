From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sun, 05 Oct 2025 13:42:56 +0000
Message-ID: <371092.rc2404491838@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2401130762@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2401130762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2404491838
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlibc/pr-1280-parse-tz.patch b/pkgs/by-name/ml/mlibc/pr-1280-parse-tz.patch
> @@ -0,0 +1,1293 @@
> [...]
> + 		if (tz == NULL)
> + 			return false;
> + 		if (*tz != '\0')
> +
> +From 51a30de9b04ad6ef52ed1d6afe119877e270ea20 Mon Sep 17 00:00:00 2001
> +From: lzcunt <lzcunt@rawr.fun>
> +Date: Thu, 2 Oct 2025 09:29:40 +0300
> +Subject: [PATCH 9/9] idk ill rewrite history before this is merged

I have a workflow of creating messy git histories then going back and cleaning it, and I left this patch at a point where it fixes issues commonly encountered in nixpkgs but doesn't implement everything. I didn't rewrite the history because I procrastinated lol

The code itself is close to mergeable, just needs some TODOs eliminated, however those details are hard to get right and not really important for the issues I encountered on Nixpkgs so it's of lower priority. Would rewriting history be enough to get the patch in nixpkgs so I can finish up the PR to mlibc shortly after?
