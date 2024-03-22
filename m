From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {wayfire, wayfire-plugins-extra}: 0.8.0 -> 0.8.1; wayfirePlugins.{focus-request,wayfire-shadows,wwp-switcher}: init
Date: Fri, 22 Mar 2024 14:40:03 +0000
Message-ID: <296824.rc1535700425@nixpkgs.nixlore.dev>
In-Reply-To: <296824.patch.54b435377ca6@nixpkgs.nixlore.dev>
References: <296824@nixpkgs.nixlore.dev> <296824.patch.54b435377ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296824#discussion_r1535700425
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix b/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix

Did not test, I saw `nlohmann_json` as new optional dep in [this bump](https://github.com/WayfireWM/wayfire-plugins-extra/commit/0780a0aebaff377b6dd073c522fcacfc14419626), is that currently useful to add?
