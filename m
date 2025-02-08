From: "dawnchan030920" <dawnchan030920@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaphor: 2.27.0 -> 3.0.0
Date: Sat, 08 Feb 2025 13:28:09 +0000
Message-ID: <378026.c2645597922@nixpkgs.nixlore.dev>
In-Reply-To: <378026@nixpkgs.nixlore.dev>
References: <378026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378026#issuecomment-2645597922
X-GitHub-Login: dawnchan030920
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @getchoo, did you test this?
>
> > Executing pythonRuntimeDepsCheck
> > Checking runtime dependencies for gaphor-3.0.0-py3-none-any.whl
> >
> > * gaphas<5.0,>=4.0 not satisfied by version 5.0.0

I'm encountering this problem on rev `9e4d5190a9482a1fb9d18adf0bdb83c6e506eaab` when building gaphor-2.27.0
