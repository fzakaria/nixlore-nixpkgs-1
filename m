From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel_6: Fix empty bzlmod lock file
Date: Fri, 22 Dec 2023 16:05:59 +0000
Message-ID: <273774.c1867851090@nixpkgs.nixlore.dev>
In-Reply-To: <273774@nixpkgs.nixlore.dev>
References: <273774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273774#issuecomment-1867851090
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's the execlog parser though, not bazel itself, so maybe we can just stop building it.

:+1:  I added a commit which skips this step on darwin.
