From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: fix nix-prefetch-* on macOS
Date: Sun, 24 Nov 2024 19:45:01 +0000
Message-ID: <358685.r2456780513@nixpkgs.nixlore.dev>
In-Reply-To: <358685@nixpkgs.nixlore.dev>
References: <358685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358685#pullrequestreview-2456780513
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is just a Nix bug. We can work around it, but I’d like to see a comment next to the occurrences pointing to the bug so we can remove it later when it’s fixed.
