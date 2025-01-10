From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cago-hakari: 0.9.33 -> 0.9.35
Date: Fri, 10 Jan 2025 12:54:37 +0000
Message-ID: <372314.c2582647605@nixpkgs.nixlore.dev>
In-Reply-To: <372314@nixpkgs.nixlore.dev>
References: <372314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372314#issuecomment-2582647605
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try adding `versionCheckHook` and `passthru.updateScript` please ?

See this example: https://github.com/NixOS/nixpkgs/blob/97568a3e7f6575eb1c7f605ae0feb6b1d29d0afb/pkgs/by-name/gl/glpi-agent/package.nix#L118-L126
