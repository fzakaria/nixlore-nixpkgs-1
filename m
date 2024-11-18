From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: disable some tests on FreeBSD
Date: Mon, 18 Nov 2024 00:06:47 +0000
Message-ID: <356761.c2481690475@nixpkgs.nixlore.dev>
In-Reply-To: <356761@nixpkgs.nixlore.dev>
References: <356761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356761#issuecomment-2481690475
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change needs to target staging, since it rebuilds, for example, the darwin stdenv.
