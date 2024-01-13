From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamr: 1.3.0 -> 1.3.1
Date: Sat, 13 Jan 2024 18:12:55 +0000
Message-ID: <280502.c1890649203@nixpkgs.nixlore.dev>
In-Reply-To: <280502@nixpkgs.nixlore.dev>
References: <280502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280502#issuecomment-1890649203
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails to build for me on macos 12 x86_64:

Thank you for the heads up. I can reproduce this as well.

~I think a bump on the Apple SDK might fix that. I will keep the derivation marked as broken in the meantime for darwin.~
