From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: enable parallel building
Date: Mon, 16 Sep 2024 18:09:38 +0000
Message-ID: <342335.c2353581976@nixpkgs.nixlore.dev>
In-Reply-To: <342335@nixpkgs.nixlore.dev>
References: <342335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342335#issuecomment-2353581976
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably needs to be rebased on staging as `gtk3` and `gtk4` depend on `sassc` (and therefore `libsass`). Same for #342336 ^^
