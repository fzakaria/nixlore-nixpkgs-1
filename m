From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret: add *bin files
Date: Wed, 07 May 2025 21:04:13 +0000
Message-ID: <405024.c2860359824@nixpkgs.nixlore.dev>
In-Reply-To: <405024@nixpkgs.nixlore.dev>
References: <405024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405024#issuecomment-2860359824
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > After merging they will be accessed from `${pkgs.zapret}/files/fake/` inside configuration.
>
> I'm a bit confused by this part: where is the logic that does that? Are users expected to add it to the config themselves?

there is `services.zapret.params` where users list params for `zapret`;
there they can use ~`${pkgs.zapret}/files/fake/`~ `${pkgs.zapret}/share/*.bin`. i could add wrappers for all of `*.bin` files for users to use something like `zapret.<binfilename>`.
