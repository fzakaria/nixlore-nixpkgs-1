From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prettier-plugin-toml: drop
Date: Sun, 30 Mar 2025 07:12:56 +0000
Message-ID: <392478.c2764423526@nixpkgs.nixlore.dev>
In-Reply-To: <392478@nixpkgs.nixlore.dev>
References: <392478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392478#issuecomment-2764423526
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh? Of course it doesn’t come with an executable—it’s a plugin. I was using it via a wrapper script that does `prettier --plugin ~/.nix-profile/lib/node_modules/prettier-plugin-toml/lib/index.js`. Please consider restoring it.
