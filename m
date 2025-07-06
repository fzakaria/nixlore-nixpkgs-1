From: "jfraudeau" <jfraudeau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm.fetchDeps: non-deterministic hash
Date: Sun, 06 Jul 2025 10:06:11 +0000
Message-ID: <422889.c3041276185@nixpkgs.nixlore.dev>
In-Reply-To: <422889@nixpkgs.nixlore.dev>
References: <422889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422889#issuecomment-3041276185
X-GitHub-Login: jfraudeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, here is a minimal repo with which I was able to reproduce the issue : https://github.com/jfraudeau/repro-pnpm-deps
The hash is correct on my laptop and fails in our custom CI worker where `/nix` is on a different partition.

Not sure how to provide an easy repro for the partition setup, I will try to do something with docker
