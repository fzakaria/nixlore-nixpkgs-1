From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Tue, 30 Jul 2024 13:37:13 +0000
Message-ID: <328258.c2258373744@nixpkgs.nixlore.dev>
In-Reply-To: <328258@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#issuecomment-2258373744
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using python311 so not having 312 doesn't bother me personally, but it looks like there isn't a good reason it's disabled.
https://github.com/vllm-project/vllm/issues/6877
other than excessively tight version bounds. I'd be ok with either disabling 312 or patching the cmake file to allow 312 and hoping that works.
