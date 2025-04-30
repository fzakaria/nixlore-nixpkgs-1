From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: fix update script
Date: Wed, 30 Apr 2025 15:19:58 +0000
Message-ID: <403032.c2842353414@nixpkgs.nixlore.dev>
In-Reply-To: <403032@nixpkgs.nixlore.dev>
References: <403032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403032#issuecomment-2842353414
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't agree with the interpretation of docs making nix-prefetch mandatory
> And nix-prefetch is https://github.com/msteen/nix-prefetch/issues/54 [>4 years no update].
> I'd rather stick to nurl here.

That is true, the docs just give a suggestion. You are right, `nurl` seems a perfectly fine option here. (don't get me wrong I use `nurl` all the time)
