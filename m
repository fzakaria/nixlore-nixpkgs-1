From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: allow passing in cargoDeps
Date: Wed, 11 Sep 2024 20:43:54 +0000
Message-ID: <340798.r2298602231@nixpkgs.nixlore.dev>
In-Reply-To: <340798@nixpkgs.nixlore.dev>
References: <340798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340798#pullrequestreview-2298602231
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The overlay you show has never worked; we've never exposed `cargoLock` in passthru, only `cargoDeps`. Are you sure you don't mean to use `wezterm.cargoDeps` (or `wezterm.passthru.cargoDeps`) in it?
