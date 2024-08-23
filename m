From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: hardinfo 0.x -> 2.x (new upstream)
Date: Fri, 23 Aug 2024 15:26:26 +0000
Message-ID: <323355.c2307319643@nixpkgs.nixlore.dev>
In-Reply-To: <323355@nixpkgs.nixlore.dev>
References: <323355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2307319643
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updated Nix expression that fetches hardinfo2 from the master branch, applies a one-line patch, and enables opengl benchmark:

TODO: hardinfo2 shells out to a bunch of tools (iperf3, lsmod, ... [full list](https://github.com/hardinfo2/hardinfo2?tab=readme-ov-file#setting-up-addition-tools)); they should be specified by the Nix package.
