From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: switch back to isolated config with env vars turned on
Date: Fri, 10 Nov 2023 00:47:05 +0000
Message-ID: <266498.c1804901192@nixpkgs.nixlore.dev>
In-Reply-To: <266498@nixpkgs.nixlore.dev>
References: <266498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266498#issuecomment-1804901192
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we somehow come up with a test case for this so we don't break it again?

It looks like `FreeCAD -c </dev/null` could be used as a simple test. It does the segfault thing and exits with code 1 on master but exits with code 0 on this PR

So I'll see if I can add it as a `installCheckPhase` here
