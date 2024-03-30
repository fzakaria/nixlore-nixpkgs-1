From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gettext: adopt and update
Date: Sat, 30 Mar 2024 11:29:00 +0000
Message-ID: <299647.c2028019978@nixpkgs.nixlore.dev>
In-Reply-To: <299647@nixpkgs.nixlore.dev>
References: <299647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299647#issuecomment-2028019978
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't put _all_ the setup hooks in a single derivation. There's already various derivations defining specific setup hooks, I'd follow that pattern. By putting them in separate derivations, you can add them to e.g. `nativeBuildInput`, and they'll get run automatically. Otherwise this sounds good to me!

I'm very glad to see this being improved, this is exactly the sort of thing the self-contained restriction of `pkgs/by-name` is for :D
