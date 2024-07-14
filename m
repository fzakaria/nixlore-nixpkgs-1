From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pjsip: fix build on python 3.12
Date: Sun, 14 Jul 2024 17:08:43 +0000
Message-ID: <325827.r2176688531@nixpkgs.nixlore.dev>
In-Reply-To: <325827@nixpkgs.nixlore.dev>
References: <325827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325827#pullrequestreview-2176688531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The final package doesn't contain any python files anymore and the passthru check fails.
```
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'pjsua2'
error: builder for '/nix/store/9nyixbszw986dwfk4czy0n5sc63yzgs9-python-pjsua2.drv' failed with exit code 1;
```
