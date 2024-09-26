From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] upower: update percentage defaults
Date: Thu, 26 Sep 2024 15:41:08 +0000
Message-ID: <344466.c2377324377@nixpkgs.nixlore.dev>
In-Reply-To: <344466@nixpkgs.nixlore.dev>
References: <344466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344466#issuecomment-2377324377
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. The type also changed to include fractional part but it probably does not matter.

But could you please include the context in the commit message (especially the Git revision the change is based on) so that it is available in git blame?

Also please use `nixos/upower` as the commit tag since you are updating the module.
