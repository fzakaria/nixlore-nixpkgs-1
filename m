From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: 2.9.2 -> 2.9.3; Enable QUIC support
Date: Wed, 06 Dec 2023 08:23:31 +0000
Message-ID: <262401.c1842410281@nixpkgs.nixlore.dev>
In-Reply-To: <262401@nixpkgs.nixlore.dev>
References: <262401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262401#issuecomment-1842410281
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update on this:

- Bumped to 2.9.0, it removes the need for some workarounds.
- Enabled `USE_QUIC_OPENSSL_COMPAT` for OpenSSL. All providers enable QUIC now.
- Default to QuicTLS, OpenSSL with QUIC compat does not seem to work nicely with mTLS, breakage of existing setups should still be zero.
