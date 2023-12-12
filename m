From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp: fix build
Date: Tue, 12 Dec 2023 16:43:00 +0000
Message-ID: <273677.c1852411935@nixpkgs.nixlore.dev>
In-Reply-To: <273677@nixpkgs.nixlore.dev>
References: <273677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273677#issuecomment-1852411935
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want to specify reproduction, flakes add nothing (the point is just to build from some Nixpkgs revision), but a specific revision would help…

Yeah, I'm only using flakes to get that one-line build experience. Since this appears to be some kind of sandbox escape (unlikely) or system-dependent nondeterminism (likely), the exact revision doesn't appear to matter.
