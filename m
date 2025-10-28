From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.debug.throwTestFailures`: init
Date: Tue, 28 Oct 2025 18:40:39 +0000
Message-ID: <416207.c3457977945@nixpkgs.nixlore.dev>
In-Reply-To: <416207@nixpkgs.nixlore.dev>
References: <416207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416207#issuecomment-3457977945
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only real question (AIUI) is "does anything consume e.g. `lib/path/tests/unit.nix` and expect it to be a particular format?"

No, I don't think so. If you can run `nix-build ci -A lib-tests` without error by default (and with error if you make any of the tests break), then all is good.
