From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.transparent-nvim: init at 2023-11-12
Date: Thu, 07 Mar 2024 09:34:22 +0000
Message-ID: <294008.c1983097605@nixpkgs.nixlore.dev>
In-Reply-To: <294008@nixpkgs.nixlore.dev>
References: <294008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294008#issuecomment-1983097605
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thank you. The do not edit notice at the top of the file made me think otherwise!
Maybe also worth changing the docs [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs-adding-new-plugins-to-nixpkgs) as well, they don't mention anything about editing `generated.nix`. Perhaps it could be clearer that after adding, some more steps need to be taken?
