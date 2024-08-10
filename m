From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tensorflow-bin: unbreak
Date: Sat, 10 Aug 2024 11:17:30 +0000
Message-ID: <333568.c2281112446@nixpkgs.nixlore.dev>
In-Reply-To: <333568@nixpkgs.nixlore.dev>
References: <333568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333568#issuecomment-2281112446
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think tensorflow is lazyloading keras, we need to patch this ig?
