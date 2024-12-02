From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: add updateScript
Date: Mon, 02 Dec 2024 23:22:09 +0000
Message-ID: <358078.c2513181948@nixpkgs.nixlore.dev>
In-Reply-To: <358078@nixpkgs.nixlore.dev>
References: <358078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358078#issuecomment-2513181948
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's now working as expected!

By adding `blink-fuzzy-lib` to `passthru` & passing `attrPath = "vimPlugins.blink-cmp.blink-fuzzy-lib";` to `nix-update-script`, it now updates both the `cargoHash` & the `version` and `hash` attrs.
