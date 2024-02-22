From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scrutiny: init at 0.7.2 (+nix module, tests)
Date: Thu, 22 Feb 2024 21:04:43 +0000
Message-ID: <289934.c1960311397@nixpkgs.nixlore.dev>
In-Reply-To: <289934@nixpkgs.nixlore.dev>
References: <289934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289934#issuecomment-1960311397
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thanks for the review ~~I've left one or two suggestions as the way things are laid out we'd end up with infinite recursion errors. Have removed the `...` from the args and resolved out other comments though!~~

Edit: I realised this was self inflicted and have made all the changes suggested. Thanks again!
