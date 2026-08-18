From: "erolm-a" <erolm-a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Tue, 18 Aug 2026 10:23:57 +0000
Message-ID: <363068.c5326866409@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-5326866409
X-GitHub-Login: erolm-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that's the case, I don't see alternatives to (better) symfarming or indexing and a bit of patching on `QFactoryLoader` and friends. It feels like we are reinventing what `glib-compile-schemas` and `dconf` do, but I can't think of a better way.
