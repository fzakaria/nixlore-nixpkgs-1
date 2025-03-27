From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.whisper: cleanup
Date: Thu, 27 Mar 2025 01:29:22 +0000
Message-ID: <382964.c2756196318@nixpkgs.nixlore.dev>
In-Reply-To: <382964@nixpkgs.nixlore.dev>
References: <382964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382964#issuecomment-2756196318
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did what I could. `carbon.routers` now imports fine, but the test still fails.

```
one # [    5.329853] graphiteWeb-pre-start[870]: /nix/store/d1s544gbdxii2s2p64a2la3dxsm7nq3h-unit-script-graphiteWeb-pre-start/bin/graphiteWeb-pre-start: line 8: /nix/store/2kmvvb22svw802mj036740n8jhh6pslm-python3.12-django-4.2.20/bin/django-admin.py: No such file or directory
```
