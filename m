From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazygit: 0.45.2 -> 0.46.0
Date: Sat, 15 Feb 2025 09:05:22 +0000
Message-ID: <382262.c2660829170@nixpkgs.nixlore.dev>
In-Reply-To: <382262@nixpkgs.nixlore.dev>
References: <382262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382262#issuecomment-2660829170
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried to build with the Go 1.22 enforcing removed, still seems to work for me.
The issue that was commented in the `package.nix` is still open but should be resolved by https://github.com/jesseduffield/lazygit/pull/4248 which was mentioned in the changelog.
