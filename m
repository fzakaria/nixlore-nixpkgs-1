From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.fileline-nvim: init at 2023-08-30
Date: Wed, 13 Dec 2023 20:46:26 +0000
Message-ID: <272961.c1854677059@nixpkgs.nixlore.dev>
In-Reply-To: <272961@nixpkgs.nixlore.dev>
References: <272961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272961#issuecomment-1854677059
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try to test out `sg-nvim` since the update script updated that plugin which required me to update the `cargoHash` of a derivation it depends on. I was able to start NeoVim with that plugin added, but was immediately faced with a requirement to authenticate with Sourcegraph, so I did not get far there.
