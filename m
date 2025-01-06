From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.papis-nvim: init at 2024-10-30
Date: Mon, 06 Jan 2025 10:52:30 +0000
Message-ID: <370745.c2572860487@nixpkgs.nixlore.dev>
In-Reply-To: <370745@nixpkgs.nixlore.dev>
References: <370745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370745#issuecomment-2572860487
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, the luarocks updater does struggle. I have never run it successfully before.
> 
> But you can generate individual plugin updates using `nix-shell -p luarocks-nix --run 'luarocks nix papis.nvim'`

Thanks a lot for the tip, it worked perfectly.
