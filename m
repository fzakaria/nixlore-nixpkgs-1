From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/starship: add presets
Date: Mon, 25 Dec 2023 19:41:53 +0000
Message-ID: <267440.c1869097498@nixpkgs.nixlore.dev>
In-Reply-To: <267440@nixpkgs.nixlore.dev>
References: <267440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267440#issuecomment-1869097498
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that we already have the required tools. `yq` works well for merging toml files. Now this MR doesn't require IFD anymore.
