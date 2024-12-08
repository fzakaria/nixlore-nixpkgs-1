From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unbound: 1.21.1 -> 1.22.0
Date: Sun, 08 Dec 2024 01:47:09 +0000
Message-ID: <350185.r2486714940@nixpkgs.nixlore.dev>
In-Reply-To: <350185@nixpkgs.nixlore.dev>
References: <350185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350185#pullrequestreview-2486714940
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the release notes

> Merge https://github.com/NLnetLabs/unbound/pull/871: DNS over QUIC. This adds quic-port: 853 and
quic-size: 8m that enable dnsoverquic, and the counters
num.query.quic and mem.quic in the statistics output.
The feature needs to be enabled by compiling with libngtcp2,
with --with-libngtcp2=path and libngtcp2 needs openssl+quic,
pass that with --with-ssl=path to compile unbound as well.

It'd be nice to have this option in Nixpkgs as well
