From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: do not run check_now test
Date: Fri, 01 Mar 2024 08:12:30 +0000
Message-ID: <292480.r1910550909@nixpkgs.nixlore.dev>
In-Reply-To: <292480@nixpkgs.nixlore.dev>
References: <292480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292480#pullrequestreview-1910550909
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM verified
```console
nix-build --expr 'with import ./. {}; tzdata.overrideAttrs { checkTarget = "check_back check_character_set check_white_space check_links check_name_lengths check_slashed_abbrs check_sorted check_tables check_ziguard check_zishrink check_tzs"; }'
```
succeeds on x64-darwin

Reviewed-by: ghost <ghost@users.noreply.github.com>
