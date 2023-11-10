From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: switch back to isolated config with env vars turned on
Date: Fri, 10 Nov 2023 21:05:02 +0000
Message-ID: <266498.c1806433830@nixpkgs.nixlore.dev>
In-Reply-To: <266498@nixpkgs.nixlore.dev>
References: <266498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266498#issuecomment-1806433830
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done! I've now also made the test check that `PYTHONPATH` works in general, in addition to making sure argument parsing doesn't fail in the same way as before this change
