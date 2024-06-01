From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: update `sha256` to fix hash mismatch
Date: Sat, 01 Jun 2024 22:36:45 +0000
Message-ID: <316524.c2143614890@nixpkgs.nixlore.dev>
In-Reply-To: <316524@nixpkgs.nixlore.dev>
References: <316524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316524#issuecomment-2143614890
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Nanotwerp! Yeah... it looks like they re-tagged the release 🥲 - here's the diff:
```diff
diff -r /nix/store/s4yv141wgygcdwnxbz11gisw0wi4kca0-source/cmake/CcacheVersion.cmake /nix/store/k29cgldbyz3sr4hzagz1353hq3mynkjz-source/cmake/CcacheVersion.cmake
25c25
< set(version_info "7e31d0591eee51723266b24b29c111a089cc7958 HEAD -> master, tag: v4.10")
---
> set(version_info "7e31d0591eee51723266b24b29c111a089cc7958 tag: v4.10")
```
