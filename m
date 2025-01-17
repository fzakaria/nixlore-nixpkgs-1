From: "wintermute-cell" <wintermute-cell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dam: init at 0-unstable-2024-11-10
Date: Fri, 17 Jan 2025 11:55:11 +0000
Message-ID: <369971.c2598203173@nixpkgs.nixlore.dev>
In-Reply-To: <369971@nixpkgs.nixlore.dev>
References: <369971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369971#issuecomment-2598203173
X-GitHub-Login: wintermute-cell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what's wrong now. It still seems to be a problem regarding the `meta.maintainters`, but only on the linux outpaths check:
```
error: evaluation aborted with the following error message: 'Failed to evaluate dam-0-unstable-2024-11-10: «unknown-meta»: has an invalid meta attrset:
  - key 'meta.maintainers' has invalid value; expected listOf<attrsOf<any>>, got
    [
      "winterveil"
    ]
```
