From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.restrictedpython: 6.2 -> 7.0
Date: Sat, 18 Nov 2023 12:44:21 +0000
Message-ID: <268256.c1817499401@nixpkgs.nixlore.dev>
In-Reply-To: <268256@nixpkgs.nixlore.dev>
References: <268256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268256#issuecomment-1817499401
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mention the two CVEs in the commit message via

```
Fixes: CVE-2023-37271, CVE-2023-41039
```

and then we need to look into if and how we patch this for release-23.05.

This is the relevant change: https://github.com/zopefoundation/RestrictedPython/commit/4134aedcff17c977da7717693ed89ce56d54c120
