From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 1.9 -> 1.11
Date: Thu, 08 Feb 2024 20:45:04 +0000
Message-ID: <286273.c1934905644@nixpkgs.nixlore.dev>
In-Reply-To: <286273@nixpkgs.nixlore.dev>
References: <286273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286273#issuecomment-1934905644
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of them are Gio errors which is addressed on PRs below:

ameba: https://github.com/NixOS/nixpkgs/pull/286275
collision: https://github.com/NixOS/nixpkgs/pull/282286
crystalline: https://github.com/NixOS/nixpkgs/pull/286276
rtfm: broken since 2023-12-29, [Hydra logs](https://hydra.nixos.org/build/248174386/nixlog/2)
