From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: service fails to start, wrong go version is probably used for build
Date: Fri, 27 Oct 2023 12:50:35 +0000
Message-ID: <263580.c1782863643@nixpkgs.nixlore.dev>
In-Reply-To: <263580@nixpkgs.nixlore.dev>
References: <263580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263580#issuecomment-1782863643
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clear report, and digging up the upstream issue! Appreciated!

I put up a PR to fix this: https://github.com/NixOS/nixpkgs/pull/263780

Since the tests pass there, that seems like a good sign the service starts up after that fix
