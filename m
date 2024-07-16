From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: disable JS test suite on Darwin
Date: Tue, 16 Jul 2024 09:32:00 +0000
Message-ID: <325844.c2230445748@nixpkgs.nixlore.dev>
In-Reply-To: <325844@nixpkgs.nixlore.dev>
References: <325844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325844#issuecomment-2230445748
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, hmm, guess we need to clean that up? 20 and 22 were broken on Hydra on `x86_64-darwin` too, so I don’t think that the version condition seems right.
