From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] leancrypto: init at 1.9.1, gnutls: build with leancrypto for PQC
Date: Sat, 12 Dec 2026 07:44:27 +0000
Message-ID: <388091.c7647521637@nixpkgs.nixlore.dev>
In-Reply-To: <388091@nixpkgs.nixlore.dev>
References: <388091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388091#issuecomment-7647521637
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current crypto announcements (while way too vague) triggered enough momentum in me to spend lots of time on closely related things, and I believe it's high time that gnutls does at least PQ-hybrid key exchange by default when available.  leancrypto is the only way to get this.

I don't feel like investing into leancrypto a lot, hoping that nettle will soon replace it as the PQ algo provider for gnutls.  I fixed at least the closure impact.
