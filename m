From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: pull the fix for a suspicious commit
Date: Mon, 01 Apr 2024 02:41:19 +0000
Message-ID: <300114.c2029061938@nixpkgs.nixlore.dev>
In-Reply-To: <300114@nixpkgs.nixlore.dev>
References: <300114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300114#issuecomment-2029061938
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Likely too early, we might need to wait a bit to let the dust settle: https://github.com/libarchive/libarchive/pull/1609#issuecomment-2027815994

Looks like the PR has settled on that patch being acceptable/sufficient: https://github.com/libarchive/libarchive/pull/1609#issuecomment-2027840959

I see Debian have released this too: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1068047

We should stick with upstream, since their change has gone through the right level of review. I'm happy to approve and merge this PR if it's re-opened.
