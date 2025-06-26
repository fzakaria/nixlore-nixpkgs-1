From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-newt: rename from newt-go
Date: Thu, 26 Jun 2025 07:17:44 +0000
Message-ID: <419531.c3007443010@nixpkgs.nixlore.dev>
In-Reply-To: <419531@nixpkgs.nixlore.dev>
References: <419531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419531#issuecomment-3007443010
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Newt is part of the Fossorial stack. It only makes sense that it is also prefixed by fosrl-.

Not according to the guideline (https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#conventions). Upstream calls their parts of the stack `gerbil`, `pangolin` and `newt`, not `fosrl-*`. 

The situation is unfortunate as two of the three names upstream has chosen are already used by other open source projects and are present in Nixpkgs. I guess that this lead to `fosrl-pangolin` in the first place.  `newt-go` is also a result of this.

The proper solution would be to ask upstream to rename but as this is likely not going to happen. If we agree that going the route with prefixing is an exception for convenience and not set precedence then I fine with with.
