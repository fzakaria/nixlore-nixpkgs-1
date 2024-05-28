From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lua-resty-jwt: unbreak build
Date: Tue, 28 May 2024 09:07:31 +0000
Message-ID: <314863.c2134712346@nixpkgs.nixlore.dev>
In-Reply-To: <314863@nixpkgs.nixlore.dev>
References: <314863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314863#issuecomment-2134712346
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got errors with GITHUB_TOKEN and `--proc 10` but it ran succesfully to completion with defaults: `nix run nixpkgs#luarocks-packages-updater`.

It seems to be possible to add a package without updating: `nix run nixpkgs#luarocks-packages-updater -- add jkeys089/lua-resty-hmac`

Edit: no, this doesn't seem to generate the entry in `generated-packages.nix`.
