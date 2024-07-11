From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.4.1 -> 1.5.0
Date: Thu, 11 Jul 2024 11:35:16 +0000
Message-ID: <326187.c2222697273@nixpkgs.nixlore.dev>
In-Reply-To: <326187@nixpkgs.nixlore.dev>
References: <326187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326187#issuecomment-2222697273
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, actually that test should be skipped if CMake isn't present.  I'll send upstream PR.
