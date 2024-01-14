From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fritz-exporter: init at 2.3.1
Date: Sun, 14 Jan 2024 16:30:57 +0000
Message-ID: <280595.c1890998591@nixpkgs.nixlore.dev>
In-Reply-To: <280595@nixpkgs.nixlore.dev>
References: <280595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280595#issuecomment-1890998591
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the package to my personal setup. Works fine so far, tried to scrap different values (connected wifi devices, dsl datarate and smart home temp).
At some point it might be useful to add a module for that, possibly it make sense to add it in the prometheus scope, like the other exporters.
A fast hacked module that i used for testing can be found here https://github.com/Shawn8901/nix-configuration/commit/1c64c6e1e4f539f04730d9928edb2d6b20740dac
