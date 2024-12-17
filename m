From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging-next] Build failure: gnuradio (due to Numpy 2)
Date: Tue, 17 Dec 2024 09:43:04 +0000
Message-ID: <365721.c2547962124@nixpkgs.nixlore.dev>
In-Reply-To: <365721@nixpkgs.nixlore.dev>
References: <365721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365721#issuecomment-2547962124
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for opening the issue and thanks for working on the `staging-next` merge! PR is at:

- https://github.com/NixOS/nixpkgs/pull/365839

I tested that patch on Nix's community builders and:

- On `aarch64-darwin` I encountered a build error with `pycairo` - shouldn't 
- On `x86_64-linux` it fixed the issue.

Please merge it unless you want to fix also the Darwin issues.
