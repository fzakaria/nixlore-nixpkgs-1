From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakasi: avoid an implicit declaration of `exit`
Date: Sat, 28 Dec 2024 22:52:44 +0000
Message-ID: <368909.c2564538522@nixpkgs.nixlore.dev>
In-Reply-To: <368909@nixpkgs.nixlore.dev>
References: <368909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368909#issuecomment-2564538522
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better to:

* Use `fetchurl` with the original source of the patch, `https://src.fedoraproject.org/rpms/kakasi/raw/4756771349822d4ccd4d74a6ce70040ca57084cb/f/kakasi-configure-c99.patch`;

* Use `autoreconfHook` in `nativeBuildInputs` to get `configure` regenerated automatically from `configure.in`.
