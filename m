From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: run upsmon as non-root user "nutmon" by default
Date: Fri, 16 Aug 2024 06:09:59 +0000
Message-ID: <318630.r2241961669@nixpkgs.nixlore.dev>
In-Reply-To: <318630@nixpkgs.nixlore.dev>
References: <318630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318630#pullrequestreview-2241961669
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should fix the TODO in NixOS (for all people) instead of making it a bit easier to fix the issue out-of-tree only for expert users, see https://github.com/NixOS/nixpkgs/pull/318630#issuecomment-2292869018. (Expert users can just `lib.mkForce` the setting anyway.)
