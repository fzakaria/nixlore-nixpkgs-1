From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prettier-plugin-toml: drop
Date: Wed, 02 Apr 2025 11:28:29 +0000
Message-ID: <392478.c2772265061@nixpkgs.nixlore.dev>
In-Reply-To: <392478@nixpkgs.nixlore.dev>
References: <392478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392478#issuecomment-2772265061
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we package prettier plugins they should be usable through something like `prettier.withPlugins (ps: [ ps.prettier-plugin-toml ])`.
