From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: tweak for autoupdate
Date: Sat, 18 Jan 2025 11:38:33 +0000
Message-ID: <374209.c2599681747@nixpkgs.nixlore.dev>
In-Reply-To: <374209@nixpkgs.nixlore.dev>
References: <374209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374209#issuecomment-2599681747
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not sure either. Currently, nixpkgs-update cannot detect updates for mongosh. After comparing it with similar packages I maintain, I think making this modification might be helpful.

No, this indeed has no effect.
`inherit (foo.bar) baz;` is exactly equivalent to `baz = foo.bar.baz`.

See https://nix.dev/manual/nix/2.24/language/syntax#inheriting-attributes.
