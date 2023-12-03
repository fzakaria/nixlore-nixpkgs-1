From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrb5: 1.20.2 -> 1.21.2
Date: Sun, 03 Dec 2023 11:27:20 +0000
Message-ID: <270081.c1837450317@nixpkgs.nixlore.dev>
In-Reply-To: <270081@nixpkgs.nixlore.dev>
References: <270081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270081#issuecomment-1837450317
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gah! I think the previous change was not too bad: looks like adding frameworks to `propagatedBuildInputs` is enough for the to be discoverable. Proposed the change as: https://github.com/NixOS/nixpkgs/pull/271846

I managed to build `nix`, but I had to disable tests in seemingly unrelated python packages. I'll ask "Nix on macOs" people to have a look is it's reasonable.
