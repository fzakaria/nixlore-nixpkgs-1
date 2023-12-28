From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap go from source
Date: Thu, 28 Dec 2023 07:16:36 +0000
Message-ID: <277244.c1870890795@nixpkgs.nixlore.dev>
In-Reply-To: <277244@nixpkgs.nixlore.dev>
References: <277244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277244#issuecomment-1870890795
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/113230 doesn't provide reasons.

I've been maintaining `go` in nixpkgs for three years now and I was the one who merged that PR. The reasons may not be explicit on the PR but non-x86 was why the source bootstrap was dropped.

> And we can use gccgo instead.

Isn't supported on darwin and gccgo has the same issues as the source bootstrap anyway.
