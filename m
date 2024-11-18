From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.grammarToPlugin: improve error message on invalid grammarPlugins
Date: Mon, 18 Nov 2024 21:40:25 +0000
Message-ID: <357062.c2484188091@nixpkgs.nixlore.dev>
In-Reply-To: <357062@nixpkgs.nixlore.dev>
References: <357062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357062#issuecomment-2484188091
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also theyre talking about reworking how host providers will work in the future for nvim? I dont know much about it, is that something we are going to have to think about? Currently we add those by just setting the host variables [like this in neovim/utils.nix](https://github.com/NixOS/nixpkgs/blob/3c28956cd3dbc885f973bde12a4fdace775af857/pkgs/applications/editors/neovim/utils.nix#L130-L156) and then we also do [this thing where we generate some sort of manifest thing?](https://github.com/NixOS/nixpkgs/blob/3c28956cd3dbc885f973bde12a4fdace775af857/pkgs/applications/editors/neovim/wrapper.nix#L191-L220) Will these still be the way to do it? Id be interested to know because I replicate that logic in nixCats as well and its the only thing I dont fully understand. I know what its for and why its there sorta but also not enough to explain it to someone. So really if anyone has any knowledge to drop on that let me know here or on discord lol

CC @teto 

(btw we have a matrix room for this: https://matrix.to/#/#nixpkgs-vim:nixos.org)
