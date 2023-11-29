From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.1.66 -> 23.10.1
Date: Wed, 29 Nov 2023 07:32:17 +0000
Message-ID: <264796.rc1408859794@nixpkgs.nixlore.dev>
In-Reply-To: <264796.rc1407584151@nixpkgs.nixlore.dev>
References: <264796@nixpkgs.nixlore.dev> <264796.rc1407584151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264796#discussion_r1408859794
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/patches/skip-formatting-python-code.patch b/pkgs/games/anki/patches/skip-formatting-python-code.patch
> @@ -1,31 +1,21 @@
> -From 104572dc7ebb75061b867158ce3d4311d8cf4594 Mon Sep 17 00:00:00 2001
> -From: Euan Kemp <euank@euank.com>

Thanks for describing your workflow, I didn't think about doing it that way. And the point about third-party patches is good. I've brought back the original header for Euan's patch and added myself in a `Co-authored-by`.
