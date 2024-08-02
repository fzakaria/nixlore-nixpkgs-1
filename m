From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 17:18:48 +0000
Message-ID: <330917.c2265828916@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2265828916
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default cachyos kernel includes patches for [sched_ext support](https://discuss.cachyos.org/t/tutorial-using-sched-ext-and-its-schedulers/158), but are we really prepared to have a kernel with speculative features that is more likely to be broken? Many people seem to jump on the meme kernels, but the benefits are so often placebo, while the maintainence effort is more concrete.
