From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.14.0 -> 1.19.0
Date: Sun, 21 Jul 2024 21:26:57 +0000
Message-ID: <324665.c2241779324@nixpkgs.nixlore.dev>
In-Reply-To: <324665@nixpkgs.nixlore.dev>
References: <324665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324665#issuecomment-2241779324
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Congratulations on finding the solution to the test failure!

I have considered changing the LOCALE, but I need to familiarize myself with it.

It doesn't sound right for a compiler-like program to emit code based on the locale of the developer's machine. It's okay to set them as attributes for testing purposes anyway.
