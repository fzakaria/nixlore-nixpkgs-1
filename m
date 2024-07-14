From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quodlibet: clean up, alternative fix for Python 3.12
Date: Sun, 14 Jul 2024 08:58:12 +0000
Message-ID: <326924.c2227271855@nixpkgs.nixlore.dev>
In-Reply-To: <326924@nixpkgs.nixlore.dev>
References: <326924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326924#issuecomment-2227271855
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that indeed fixes the `gdist` problem. I still do get a (single) test failure though:
```
quodlibet-full> =================================== FAILURES ===================================
quodlibet-full> ________________________ TCovers.test_cover_path_lastfm ________________________
quodlibet-full> tests/plugin/test_covers.py:45: in test_cover_path_lastfm
quodlibet-full>     plugin_cls = self.plugins["lastfm-cover"].cls
quodlibet-full> E   KeyError: 'lastfm-cover'
```
