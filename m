From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua,uiua-unstable: useFetchCargoVendor
Date: Sat, 25 Jan 2025 05:40:22 +0000
Message-ID: <376519.c2613794201@nixpkgs.nixlore.dev>
In-Reply-To: <376519@nixpkgs.nixlore.dev>
References: <376519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376519#issuecomment-2613794201
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason fetching the crates using `fetchCargoVendor` was very slow for me, so building the `uiua-0.14.1-vendor-staging` derivation took more than eight minutes. Compared to `cargo vendor` which finished in just a few seconds.

For me it *only* took 45s on a ~200mbps wifi connection.

```
┃       ├─ ✔ uiua-0.14.1-vendor-staging ⏱ 45s
┃    ┌─ ✔ uiua-0.14.1-vendor ⏱ 14s
```
