From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaPackages: update on 2024-04-12
Date: Sun, 31 Mar 2024 08:34:44 +0000
Message-ID: <294057.c2028601714@nixpkgs.nixlore.dev>
In-Reply-To: <294057@nixpkgs.nixlore.dev>
References: <294057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294057#issuecomment-2028601714
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks so much @mrcjkb ! Now `luaPackages.toml` builds fine.

As for the number of rebuilds, usually this is not a problem because those packages are really trivial.
For instance, we do the bulk vim plugin updates directly on master.

Of course, I will let @teto have the final word.
