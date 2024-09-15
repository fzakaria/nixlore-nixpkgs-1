From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some setup hooks attempt to add phases to nonexistent `postHooks` array
Date: Sun, 15 Sep 2024 01:27:06 +0000
Message-ID: <341930.c2351274428@nixpkgs.nixlore.dev>
In-Reply-To: <341930@nixpkgs.nixlore.dev>
References: <341930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341930#issuecomment-2351274428
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While attempting a "fix" for the lxqt-build-tools, I noticed that the fix actually somehow god rid of the cmake flags. This immediately signals to me that somehow, `postHooks` _was_ in fact activating, though I cannot find **any** mention of it anywhere in nixpkgs besides the above package. This definitely seems like a documentation problem more than anything now.
