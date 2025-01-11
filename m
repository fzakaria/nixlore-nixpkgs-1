From: "siddharth-narayan" <siddharth-narayan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_quantum: init at 3.3.2
Date: Sat, 11 Jan 2025 08:57:46 +0000
Message-ID: <364167.c2585163453@nixpkgs.nixlore.dev>
In-Reply-To: <364167@nixpkgs.nixlore.dev>
References: <364167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364167#issuecomment-2585163453
X-GitHub-Login: siddharth-narayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, the PR accidentally closed after I force pushed the wrong commit!

> I'm also not really happy with introducing a default package for every provider combination.

> Ideally we should have a `providers` or something that we can pass a list of providers to add. `openssl.override { providers = [ ... ]`

Ah, I didn't realize that the problem was the extra provider package instead of the override being available on the normal openssl package. I've changed the code to match this suggestion, so now anyone can add their own providers with ```openssl.override```
