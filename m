From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unbound: 1.21.1 -> 1.22.0
Date: Sun, 08 Dec 2024 15:59:34 +0000
Message-ID: <350185.c2526194860@nixpkgs.nixlore.dev>
In-Reply-To: <350185@nixpkgs.nixlore.dev>
References: <350185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350185#issuecomment-2526194860
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like our dependencies aren't ready for QUIC support yet. We need to create a variant of ngtcp2 with openssl support, as well as build OpenSSL with QUIC support. I think we should do this in a subsequent PR to get this shipped first.

Edit: nevermind! It seems like "OpenSSL" means quictls here, as ngtcp2 uses that instead of upstream OpenSSL.
