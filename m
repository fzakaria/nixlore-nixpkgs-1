From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: use sharedLibrary extension
Date: Sun, 12 Jan 2025 22:43:37 +0000
Message-ID: <373302.c2585948290@nixpkgs.nixlore.dev>
In-Reply-To: <373302@nixpkgs.nixlore.dev>
References: <373302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373302#issuecomment-2585948290
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following two
```
Require check failed for the following modules:
  - blink.cmp.fuzzy.init
  - blink.cmp.fuzzy.rust
```
are failing with
```
E5108: Error executing lua module 'blink_cmp_fuzzy' not found:
```
