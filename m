From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.transparent-nvim: init at 2023-11-12
Date: Thu, 07 Mar 2024 09:20:31 +0000
Message-ID: <294008.c1983068795@nixpkgs.nixlore.dev>
In-Reply-To: <294008@nixpkgs.nixlore.dev>
References: <294008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294008#issuecomment-1983068795
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This by itself doesn't do anything.
You need to edit `plugins/generated.nix` as well.
See this PR for example: https://github.com/NixOS/nixpkgs/pull/278511/files
