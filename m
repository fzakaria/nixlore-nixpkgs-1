From: "paschoal" <paschoal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfa: 2.60.2 -> 2.61.0
Date: Fri, 15 Nov 2024 21:44:59 +0000
Message-ID: <356168.c2479981601@nixpkgs.nixlore.dev>
In-Reply-To: <356168@nixpkgs.nixlore.dev>
References: <356168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356168#issuecomment-2479981601
X-GitHub-Login: paschoal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry to put one more rock on top of it, it seems there are more dependencies missing.

ran into this error whenever trying to run any of the import functionalities.
```
(pyfa.py:779985): GLib-GIO-ERROR **: 16:43:03.860: No GSettings schemas are installed on the system
```
