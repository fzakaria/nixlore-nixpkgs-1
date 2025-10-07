From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Tue, 07 Oct 2025 10:17:09 +0000
Message-ID: <371092.rc2410131297@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2401130762@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2401130762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2410131297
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

I have gotten the patch to a mergeable state, upstream PR is blocked by reviews and a test suite bug.
