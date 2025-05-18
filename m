From: "Tchekda" <Tchekda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird-lg: disable frontend checks on darwin
Date: Sun, 18 May 2025 13:33:41 +0000
Message-ID: <408384.c2888993514@nixpkgs.nixlore.dev>
In-Reply-To: <408384@nixpkgs.nixlore.dev>
References: <408384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408384#issuecomment-2888993514
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a good idea to skip all tests just because of one.

At the time, I reported the issue to the bird-lg maintainer and he was reactive to adapt the code to meet nix requirements 
https://github.com/xddxdd/bird-lg-go/issues/46

I would suggest having the same approach here
