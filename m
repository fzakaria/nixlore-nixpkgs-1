From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: 1.1.0 -> 1.1.2
Date: Mon, 17 Feb 2025 17:45:29 +0000
Message-ID: <381855.c2663777241@nixpkgs.nixlore.dev>
In-Reply-To: <381855@nixpkgs.nixlore.dev>
References: <381855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381855#issuecomment-2663777241
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The aarch64-darwin build of this [failed](https://github.com/NixOS/nixpkgs/pull/381855#issuecomment-2657848013), and currently you cannot build ghostty 1.1.2 with nix-darwin as it has been marked broken.

This is a known issue with building Ghostty on Darwin. It requires updates in NixOS to xcodebuild and possibly other packages as well. I am not a macOS user so I don't know the full details of what is needed.
