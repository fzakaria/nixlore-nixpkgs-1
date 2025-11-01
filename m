From: "denisfalqueto" <denisfalqueto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Sat, 01 Nov 2025 19:07:05 +0000
Message-ID: <377643.c3476684548@nixpkgs.nixlore.dev>
In-Reply-To: <377643@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643#issuecomment-3476684548
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Since tags weren't reset/removed, nor source did change, i'd suggest not replacing the version itself with 0, you can use 1.2.2-unstable-DATE.
> > And probably additionally specify that you moved it to /by-name
> 
> what do you mean, source didn't change? i think labeling it 1.2.2-xxx is bad, also since 1.2.2 is not the latest version tag, that is an alpha version.

I agree with that! If a codebase is tagged with a version, that implies that a new version is being opened for contribution. So a better version forward would be 1-unstable or smh.
