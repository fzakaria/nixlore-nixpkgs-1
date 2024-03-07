From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.transparent-nvim: init at 2023-11-12
Date: Thu, 07 Mar 2024 10:00:23 +0000
Message-ID: <294008.c1983155402@nixpkgs.nixlore.dev>
In-Reply-To: <294008@nixpkgs.nixlore.dev>
References: <294008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294008#issuecomment-1983155402
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, thank you. The do not edit notice at the top of the file made me think otherwise!
> Maybe also worth changing the docs [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs-adding-new-plugins-to-nixpkgs) as well, they don't mention anything about editing `generated.nix`. Perhaps it could be clearer that after adding, some more steps need to be taken?

Actually, it was not supposed to be like that.
To add the relevant snippet to `generated.nix` you were expected to run the `vim-plugins-updater` script. The issue with this approach is that it will update **all** the plugins. The PR for adding a plugin is not the right place to update everything else.
