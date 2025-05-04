From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngtcp2-gnutls: 1.11.0 -> 1.12.0
Date: Sun, 04 May 2025 08:03:26 +0000
Message-ID: <399212.c2849069936@nixpkgs.nixlore.dev>
In-Reply-To: <399212@nixpkgs.nixlore.dev>
References: <399212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399212#issuecomment-2849069936
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's annoying that `nixosTests.kea` is a bit flaky, and that's probably why the warning above:
https://gitlab.nic.cz/knot/knot-dns/-/commit/d6bd4e8ae0029b69f4cc4ba63d371b15a00a59dd
