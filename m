From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: Bump default version from 74 to 76
Date: Sun, 02 Feb 2025 16:35:07 +0000
Message-ID: <372692.c2629464174@nixpkgs.nixlore.dev>
In-Reply-To: <372692@nixpkgs.nixlore.dev>
References: <372692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372692#issuecomment-2629464174
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For who is going to build Firefox against this (which is a requirement for 136+), you need to force `moz.configure` to link against `libicu-uc`. Otherwise, it will fail with missing `icu_76::UnicodeSet` symbols.
