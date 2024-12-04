From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_19: 19.1.4 -> 19.1.5
Date: Wed, 04 Dec 2024 14:29:11 +0000
Message-ID: <361678.c2517602392@nixpkgs.nixlore.dev>
In-Reply-To: <361678@nixpkgs.nixlore.dev>
References: <361678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361678#issuecomment-2517602392
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotcha. Okay, I think we're good then -- they were broken on the emscripten bump's nixpkgs-review too (https://github.com/NixOS/nixpkgs/pull/343743#issuecomment-2508806807), but usually work out okay in hydra afterwards. I haven't dug enough to find out why.
