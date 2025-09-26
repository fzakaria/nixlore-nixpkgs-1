From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autobase: init at 7.7.0
Date: Fri, 26 Sep 2025 15:46:43 +0000
Message-ID: <403638.c3339293195@nixpkgs.nixlore.dev>
In-Reply-To: <403638@nixpkgs.nixlore.dev>
References: <403638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403638#issuecomment-3339293195
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the reasoning behind packaging this and other similar components is explained in [this comment](https://github.com/NixOS/nixpkgs/pull/404422#issuecomment-2862153786), which was perhaps a bit too hopeful at the time.

I agree with you that these libraries aren't providing any value at the moment and we haven't gotten to making them work together, so feel free to drop it if you think that's the best course of action.

We can re-introduce them later after we figure out how to properly compose them (if that's even needed at all).

Here are the other packages from the same project (`Hypermachines`) that you can also drop:
- corestore
- hyperblobs
- hypercore
- hyperswarm
