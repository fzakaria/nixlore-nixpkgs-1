From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: Remove the nvim-cmp dependency on cmp-sources
Date: Sun, 24 Nov 2024 21:42:46 +0000
Message-ID: <358809.r2456804661@nixpkgs.nixlore.dev>
In-Reply-To: <358809@nixpkgs.nixlore.dev>
References: <358809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358809#pullrequestreview-2456804661
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If someone uses cmp plugin, I would assume they have already installed and configured cmp itself. Though, we should prevent adding `nvim-cmp` to dependencies somehow for the future.
