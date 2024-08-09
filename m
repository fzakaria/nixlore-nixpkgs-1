From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-information: 0.6.0 -> 0.7.0
Date: Fri, 09 Aug 2024 17:12:18 +0000
Message-ID: <332785.c2278387679@nixpkgs.nixlore.dev>
In-Reply-To: <332785@nixpkgs.nixlore.dev>
References: <332785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332785#issuecomment-2278387679
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macOS build is failing because it's trying to build curl, even if I put curl in buildInputs.  Not sure why…
