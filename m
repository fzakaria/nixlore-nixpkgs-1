From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Test for broken URLs in `manpage-urls.json`
Date: Thu, 14 Dec 2023 21:03:00 +0000
Message-ID: <273773.rc1427281318@nixpkgs.nixlore.dev>
In-Reply-To: <273773.rc1427263718@nixpkgs.nixlore.dev>
References: <273773@nixpkgs.nixlore.dev> <273773.rc1427263718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273773#discussion_r1427281318
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/doc/check-manpage-urls.py b/maintainers/scripts/doc/check-manpage-urls.py

Having a test under `pkgs/test` but not referenced by its `default.nix` sounds to me more confusing than anything else, TBH.  Would it not make sense to move it under `doc/` in that case?
