From: "BlueDrink9" <BlueDrink9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Birdtray hard codes a default path
Date: Sun, 08 Dec 2024 04:25:28 +0000
Message-ID: <291745.c2525412289@nixpkgs.nixlore.dev>
In-Reply-To: <291745@nixpkgs.nixlore.dev>
References: <291745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291745#issuecomment-2525412289
X-GitHub-Login: BlueDrink9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How come it couldn't be patched just by setting `OPT_THUNDERBIRD_CMDLINE=/run/current-system/sw/bin/thunderbird`? Then it will still work across changes in Thunderbird binary
