From: "SMFloris" <SMFloris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: unstable-2021-07-30 -> 0.5.5
Date: Sun, 03 Dec 2023 09:17:26 +0000
Message-ID: <271534.c1837419843@nixpkgs.nixlore.dev>
In-Reply-To: <271534@nixpkgs.nixlore.dev>
References: <271534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271534#issuecomment-1837419843
X-GitHub-Login: SMFloris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it appears we still have the following things that fail:

- on aarch64-linux: it does not even build -- will investigate
- on aarch64-darwin: build succeeds, but 2 tests out of 733 fail
- on x86_x64-darwin: build succeeds, but 1 test out of 733 fail

It does seem like the tests that fail are known issues in this release. It is expected that a new language that didn't even hit 1.0 will have these, but I will investigate more as time allows.

The thing that does concern me is the aarch64-linux build.This should probably work; will check upstream as well.
