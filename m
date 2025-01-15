From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0-unstable-2024-08-27 -> 0-unstable-2025-01-13, fix cross
Date: Wed, 15 Jan 2025 10:10:48 +0000
Message-ID: <373848.c2592216134@nixpkgs.nixlore.dev>
In-Reply-To: <373848@nixpkgs.nixlore.dev>
References: <373848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373848#issuecomment-2592216134
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, it cross-compiles fine now for aarch64.

> I fixed capnproto cross some time ago but didn't get around to making a PR.

Should we perhaps add a note to remove those two flags after the `capnproto` fix is merged?
