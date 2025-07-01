From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.plantuml-nvim: init at 2025-06-16
Date: Tue, 01 Jul 2025 13:47:59 +0000
Message-ID: <421504.r2975532654@nixpkgs.nixlore.dev>
In-Reply-To: <421504@nixpkgs.nixlore.dev>
References: <421504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421504#pullrequestreview-2975532654
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but can you change the commit history to:
- `vimPlugins.LibDeflate-nvim: init at 2025-06-16`
- `vimPlugins.plantuml-nvim: init at 2025-06-16` (adding the plugin and declaring the dependency in `overrides.nix`
?
