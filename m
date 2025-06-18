From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.9.57 -> 0.9.58
Date: Wed, 18 Jun 2025 20:01:50 +0000
Message-ID: <417929.c2985537225@nixpkgs.nixlore.dev>
In-Reply-To: <417929@nixpkgs.nixlore.dev>
References: <417929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417929#issuecomment-2985537225
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417929`
Commit: `c807b6b9fb30b449b454813140858cf27219b76f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- readest

---
### `aarch64-linux`

  :x: 1 package failed to build:

- readest

---

Error logs: `aarch64-linux`

readest
<pre>┌   /_app                                      0 B         199 kB
├ ƒ /api/deepl/translate                       0 B         199 kB
├ ƒ /api/storage/delete                        0 B         199 kB
├ ƒ /api/storage/download                      0 B         199 kB
├ ƒ /api/storage/upload                        0 B         199 kB
├ ƒ /api/sync                                  0 B         199 kB
├ ƒ /api/user/delete                           0 B         199 kB
└ ○ /reader/[ids] (6100 ms)                 349 kB         548 kB
+ First Load JS shared by all               338 kB
  ├ chunks/framework-4d214977d9f6b1b8.js   57.5 kB
  ├ chunks/main-3c5cd10fa0fca7b6.js        33.9 kB
  ├ chunks/pages/_app-587de876567e9bfb.js   105 kB
  ├ css/2670fea8e491006b.css                139 kB
  └ other shared chunks (total)            2.58 kB

○  (Static)   prerendered as static content
ƒ  (Dynamic)  server-rendered on demand

       Error failed to build app:
    - Target aarch64-unknown-linux-gnu does not exist. Please run `rustup target list` to see the available targets.</pre>
