From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perses: fix platform
Date: Wed, 09 Jul 2025 18:01:35 +0000
Message-ID: <423807.c3053542577@nixpkgs.nixlore.dev>
In-Reply-To: <423807@nixpkgs.nixlore.dev>
References: <423807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423807#issuecomment-3053542577
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `lib.platforms.unix` _includes_ darwin already. So this is exactly what you'd expect.
> 
> But with this change, this package will not be built on hydra anymore. We need `meta.platforms` to do that.
> 
> So my "request changes" means: No, we should not do that.

Thanks for clarification.
