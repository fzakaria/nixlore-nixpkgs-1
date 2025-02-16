From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sun, 16 Feb 2025 21:51:27 +0000
Message-ID: <378705.r2619505875@nixpkgs.nixlore.dev>
In-Reply-To: <378705@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#pullrequestreview-2619505875
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The high level restructuring looks like a win to me! :)

I know a lot of the code was just moved around, but I went through it anyways. There's one thing that looks suspiciously like a race condition to me.
