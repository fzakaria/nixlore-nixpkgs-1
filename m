From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Mon, 19 Aug 2024 15:36:39 +0000
Message-ID: <335579.rc1721988147@nixpkgs.nixlore.dev>
In-Reply-To: <335579.rc1721965877@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev> <335579.rc1721965877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#discussion_r1721988147
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gnupatch/Abort_when_cleaning_up_fails.patch b/pkgs/tools/text/gnupatch/Abort_when_cleaning_up_fails.patch
> @@ -0,0 +1,51 @@
> +From b7b028a77bd855f6f56b17c8837fc1cca77b469d Mon Sep 17 00:00:00 2001
> +From: Andreas Gruenbacher <agruen@gnu.org>
> +Date: Fri, 28 Jun 2019 00:30:25 +0200

I would be in favour of bumping to a Git revision given the number of fixes since then.

I think we should split out the two commits you mentioned into separate PRs so we can discuss things like that.
