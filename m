From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing: add missing `--fail` to `curl`
Date: Sat, 22 Mar 2025 18:12:32 +0000
Message-ID: <390742.c2745395848@nixpkgs.nixlore.dev>
In-Reply-To: <390742@nixpkgs.nixlore.dev>
References: <390742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390742#issuecomment-2745395848
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same in my local integration tests (repeated `curl: (22) The requested URL returned error: 404`, and eventually timeout). The NixOS tests don't have/see a problem though. I think we should revert until this is better understodd.
