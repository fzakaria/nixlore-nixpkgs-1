From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.telescope-emoji-nvim: init at 2022-12-08
Date: Wed, 22 May 2024 16:48:49 +0000
Message-ID: <313731.c2125293014@nixpkgs.nixlore.dev>
In-Reply-To: <313731@nixpkgs.nixlore.dev>
References: <313731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313731#issuecomment-2125293014
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~https://nixos.org/manual/nixpkgs/stable/#adding-new-plugins-to-nixpkgs is unclear about what needs to be done to have a simple vim plugin added as a package.~~

~~`nix run .#vimPluginsUpdater` created a bunch of unwanted commits, but they seem necessary for the plugin package to be usable...~~

I ended up reading the diffs, picking what is relevant, and ignoring the rest.
