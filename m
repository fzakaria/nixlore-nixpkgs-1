From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.muren-nvim: init at 2023-08-26
Date: Tue, 05 Nov 2024 14:48:41 +0000
Message-ID: <353828.c2457375601@nixpkgs.nixlore.dev>
In-Reply-To: <353828@nixpkgs.nixlore.dev>
References: <353828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353828#issuecomment-2457375601
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems like the plugin doesn't need a setup function.

Are you sure ?
Isn't the [config = true](https://github.com/AckslD/muren.nvim?tab=readme-ov-file#installation) automatically calling the `setup` function ?
