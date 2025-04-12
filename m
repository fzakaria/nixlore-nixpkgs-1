From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.plotly: 5.24.1 -> 6.0.1
Date: Sat, 12 Apr 2025 02:57:40 +0000
Message-ID: <397787.c2798408776@nixpkgs.nixlore.dev>
In-Reply-To: <397787@nixpkgs.nixlore.dev>
References: <397787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397787#issuecomment-2798408776
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You don't have to target staging for <500 python rebuilds, keep your sanity instead.

I somehow remember the mandatory staging threshold as 500 packages, and the threshold I'd been personally using was 100. I can no longer seem to find a reference to any threshold at all (maybe it got removed with the infrastructure change?). If you're happy with this PR targeting master, I trust your judgment call on this more than mine.

EDIT: Never mind, I OOMed
