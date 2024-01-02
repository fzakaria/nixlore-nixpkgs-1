From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nixos/qbittorrent init
Date: Tue, 02 Jan 2024 21:16:28 +0000
Message-ID: <278239.c1874578099@nixpkgs.nixlore.dev>
In-Reply-To: <278239@nixpkgs.nixlore.dev>
References: <278239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278239#issuecomment-1874578099
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For custom WebUIs, users should just configure it separately and set something like `serverConfig.WebUI.RootFolder = ${some-custom-webui-drv}`. I don't think this module needs to add it to systemPackages or do anything special, apart from maybe documenting the option and typing it.

definitely agreeable, documenting it especially.
