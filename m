From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim-unwrapped
Date: Sun, 09 Feb 2025 17:51:38 +0000
Message-ID: <366245.c2646436857@nixpkgs.nixlore.dev>
In-Reply-To: <366245@nixpkgs.nixlore.dev>
References: <366245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366245#issuecomment-2646436857
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm betting so. Looks like hydra had a transient build failure right about when this was posted and has since been okay: https://hydra.nixos.org/job/nixpkgs/trunk/neovim-unwrapped.aarch64-darwin/all
