From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonCatchConflictsHook: scan $out, not sys.path (2)
Date: Mon, 12 Feb 2024 12:42:58 +0000
Message-ID: <287957.c1938609614@nixpkgs.nixlore.dev>
In-Reply-To: <287957@nixpkgs.nixlore.dev>
References: <287957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287957#issuecomment-1938609614
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing we should most probably do before a merge is to handle `catch_conflicts_py2.py` in some way

I now made the hook compatible to all python 3 version we still support (from 3.8). Also tested that it works on pypy.

After this, only python2.7 still uses the legacy hook, which seems fine, as it's only used for a handful of packages anymore. I feel mentioning the difference between python 2.7 and 3.x in the manual might confuse people more than it actually helps, but happy to change my mind on this.
