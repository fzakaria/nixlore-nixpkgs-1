From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.5.0 -> 1.5.1
Date: Tue, 20 May 2025 12:30:33 +0000
Message-ID: <408920.r2853987386@nixpkgs.nixlore.dev>
In-Reply-To: <408920@nixpkgs.nixlore.dev>
References: <408920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408920#pullrequestreview-2853987386
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The failure looks like an usual "staging is broken" thing and not related to this update

I've built the patch locally on nixos-unstable, nixosTests.bpf passes fine (so at least pahole/bpftrace appear to work)
(... and I need to figure out how to make the test use a smaller virt kernel instead of the default full blown kernel if I want to do this again for future libbpf updates, default config's linux is too big for my /tmp)

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
