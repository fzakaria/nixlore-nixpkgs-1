From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clazy: fix darwin builds
Date: Fri, 03 Jan 2025 19:23:45 +0000
Message-ID: <366479.c2569708336@nixpkgs.nixlore.dev>
In-Reply-To: <366479@nixpkgs.nixlore.dev>
References: <366479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366479#issuecomment-2569708336
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
┏━ Dependency Graph:
┃ ┌─ ↓ ✔ stdenv-darwin
┃ ├─ ✔ clazy-1.13 ⏱ 25s
┃ ✔ review-shell
┣━━━ Builds          │ Downloads       │ Host
┃        │ ✔ 2 │     │     │     │     │ localhost
┃        │     │     │     │ ↓ 1 │     │ https://cache.nixos.org
┗━ ∑ ⏵ 0 │ ✔ 2 │ ⏸ 0 │ ↓ 0 │ ↓ 1 │ ⏸ 0 │ Finished at 20:22:38 after 29s
--------- Report for 'aarch64-darwin' ---------
1 package built:
clazy
```
