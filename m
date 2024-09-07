From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Sat, 07 Sep 2024 01:55:58 +0000
Message-ID: <330595.c2334997411@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2334997411
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  how exactly the custom manual-packages can be built by elpaBuild?

To be clear, I am talking about using the same process to generate MELPA and GNU ELPA packages.  I am not talking about replacing `melpaBuild` with `elpaBuild`.  `melpaBuild` is the perfect choice for `manualPackages`.
