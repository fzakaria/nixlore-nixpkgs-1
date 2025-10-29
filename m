From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: GTK 2 removal
Date: Wed, 29 Oct 2025 07:40:12 +0000
Message-ID: <410814.c3460207260@nixpkgs.nixlore.dev>
In-Reply-To: <410814@nixpkgs.nixlore.dev>
References: <410814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410814#issuecomment-3460207260
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `Stepmania` was upgraded to gtk3 in https://github.com/NixOS/nixpkgs/pull/456327
- `Zandronum Alpha` was dropped by https://github.com/NixOS/nixpkgs/pull/453640
- `ibus` dropped support for gtk2 in: https://github.com/NixOS/nixpkgs/commit/2b122abc406018898e143985d5fe92dc20f4dee9
- `ventoy` seems to be a false positive, it uses gtk3.
