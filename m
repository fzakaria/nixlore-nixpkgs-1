From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk 1.3.1 -> 1.3.8
Date: Tue, 04 Mar 2025 17:15:22 +0000
Message-ID: <387034.rc1979889459@nixpkgs.nixlore.dev>
In-Reply-To: <387034.r2658379113@nixpkgs.nixlore.dev>
References: <387034@nixpkgs.nixlore.dev> <387034.r2658379113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387034#discussion_r1979889459
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk/fix.py b/pkgs/by-name/ru/rustdesk/fix.py
> @@ -0,0 +1,32 @@
> +import json

nitpick, but it would be nice to have a short comment of what this script does.
