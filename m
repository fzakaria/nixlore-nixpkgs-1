From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-bidi: add missing dependency libiconv to fix darwin build
Date: Sun, 15 Sep 2024 22:05:29 +0000
Message-ID: <342149.c2351807328@nixpkgs.nixlore.dev>
In-Reply-To: <342149@nixpkgs.nixlore.dev>
References: <342149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342149#issuecomment-2351807328
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failures are caused by unrelated broken `pyhanko`. I am marking it as broken in #342157.
