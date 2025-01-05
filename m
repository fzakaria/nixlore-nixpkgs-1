From: "siddharth-narayan" <siddharth-narayan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_quantum: init at 3.3.2
Date: Sun, 05 Jan 2025 06:57:19 +0000
Message-ID: <364167.c2571524511@nixpkgs.nixlore.dev>
In-Reply-To: <364167@nixpkgs.nixlore.dev>
References: <364167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364167#issuecomment-2571524511
X-GitHub-Login: siddharth-narayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, whenever you're free!

> Ideally we should have a better way to load providers and engines so that we don't have to create custom packages when we want to add more providers.

I'm not sure how this would be possible? The best thing I can think of is an "empty" default openssl package, for example named openssl_with_providers without any providers that it's possible to override later.
