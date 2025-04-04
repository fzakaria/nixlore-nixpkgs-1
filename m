From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love_0_10: add missing xorg.libX11 depend
Date: Fri, 04 Apr 2025 20:18:07 +0000
Message-ID: <395871.c2779657371@nixpkgs.nixlore.dev>
In-Reply-To: <395871@nixpkgs.nixlore.dev>
References: <395871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395871#issuecomment-2779657371
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, good point/ Proposed `staging-next` cherry-pick as:
- https://github.com/NixOS/nixpkgs/pull/396117

As it's the same commit it should not cause problems when `staging-next` and `staging` merge again.
