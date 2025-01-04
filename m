From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_quantum: init at 3.3.2
Date: Sat, 04 Jan 2025 08:42:44 +0000
Message-ID: <364167.c2570786412@nixpkgs.nixlore.dev>
In-Reply-To: <364167@nixpkgs.nixlore.dev>
References: <364167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364167#issuecomment-2570786412
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thillux @ulrikstrid Could you please take a look?

I'm a bit low on bandwidth currently, I can try to find some time next week for a review.

Ideally we should have a better way to load providers and engines so that we don't have to create custom packages when we want to add more providers.
