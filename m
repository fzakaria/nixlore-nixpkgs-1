From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] php84: init at 8.4.0alpha1
Date: Sat, 06 Jul 2024 19:45:03 +0000
Message-ID: <324831.c2211911793@nixpkgs.nixlore.dev>
In-Reply-To: <324831@nixpkgs.nixlore.dev>
References: <324831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324831#issuecomment-2211911793
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, for some reason I now get

```
=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
APC: Bug #61742 preload_path does not work due to incorrect string length (variant 1) [tests/apc54_014.phpt]
=====================================================================
```

Is that what you meant?
