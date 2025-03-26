From: "za3k" <za3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Wed, 26 Mar 2025 00:42:13 +0000
Message-ID: <392426.rc2013127688@nixpkgs.nixlore.dev>
In-Reply-To: <392426@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#discussion_r2013127688
X-GitHub-Login: za3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qr-backup/disable-fragile-regression-tests.patch b/pkgs/by-name/qr/qr-backup/disable-fragile-regression-tests.patch
> @@ -0,0 +1,41 @@
> [...]
> +index c57744cde0ef..72a3498d06ac 100644
> +--- a/tests/test.py
> ++++ b/tests/test.py
> +@@ -195,6 +195,7 @@ BLESSED_OUTPUT = {
> +     '1K zeros, self-check': 'c952b0a40d1fa655b367b274672e0a9b1d56fc034fc690230a0ad842bc4eef53',
> +     '1K random, self-check': '0b330dbdabb7f987cff35d262d2e8512506eff5ae010b9c9918251de26f5d633',
> + }
> ++BLESSED_OUTPUT = dict.fromkeys(BLESSED_OUTPUT, None)

This is a good solution and I applaud your coding skills. I would not be able to come up with this patch for most codebases.
