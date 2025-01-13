From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password cli stuck on read
Date: Mon, 13 Jan 2025 14:20:54 +0000
Message-ID: <373415.c2587233645@nixpkgs.nixlore.dev>
In-Reply-To: <373415@nixpkgs.nixlore.dev>
References: <373415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373415#issuecomment-2587233645
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed this is a problem with 1password GUI and not with 1password CLI. I downgraded 1password GUI to 8.10.23 from nixpkgs 7a339d87931bba829f68e94621536cad9132971a from 2024-01-25 using https://lazamar.co.uk/nix-versions/, while still using the recent 1password CLI from nixpkgs-unstable. This combination works.
