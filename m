From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Thu, 22 May 2025 22:52:21 +0000
Message-ID: <409848.c2902793917@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-2902793917
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue was supposed to have been fixed by https://github.com/NixOS/nixpkgs/pull/401942

It is still in staging, unfortunately.
I have forgotten to backport it up until now, but now [I have opened the backport PR](https://github.com/NixOS/nixpkgs/pull/409945).
I'll merge it in a day probably.
