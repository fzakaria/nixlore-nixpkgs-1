From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/synapse: implement more advanced integration test
Date: Fri, 22 May 2026 13:09:23 +0000
Message-ID: <400845.c4518939172@nixpkgs.nixlore.dev>
In-Reply-To: <400845@nixpkgs.nixlore.dev>
References: <400845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400845#issuecomment-4518939172
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was told by @emilylange about rust-federation-tester, so I revived this branch and packaged the backend of it.

cc @networkException 

---

I decided to keep using `matrix-commander`: it seems to have more features I need in comparison to `matrix-commander-rs` (e.g. joining the last invited room) and I haven't found another decent CLI tool for that use-case.
