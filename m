From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NDI6 SDK + DistroAV obs-studio plugin
Date: Sun, 29 Dec 2024 14:45:17 +0000
Message-ID: <368924.c2564746545@nixpkgs.nixlore.dev>
In-Reply-To: <368924@nixpkgs.nixlore.dev>
References: <368924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368924#issuecomment-2564746545
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good work! Just one thing: the commits were not fully squashed (you need to force push your branch after squashing). There should be three commits:

1. `maintainers: add globule655` which only adds your maintainer entry to `maintainer-list.nix`.
2. `obs-studio-plugins.distroav: init at 6.0.0` which only adds the `distroav` package.
3. `ndi-6: init at 6.1.1` which only adds the `ndi-6` package.

All of the fixes should be squashed into the two latter commits.
