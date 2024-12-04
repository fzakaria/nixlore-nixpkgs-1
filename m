From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_19: 19.1.4 -> 19.1.5
Date: Wed, 04 Dec 2024 13:48:03 +0000
Message-ID: <361678.c2517454081@nixpkgs.nixlore.dev>
In-Reply-To: <361678@nixpkgs.nixlore.dev>
References: <361678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361678#issuecomment-2517454081
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @alyssais -- you mean because of libxml2 and xmlmirror or something else? Nothing in the changelog is jumping out at me suspiciously. The emscriptenPackages are pretty finicky (at least until something like https://github.com/NixOS/nixpkgs/pull/217428 reorganizes them, I suppose) and are often broken. emscripten and binaryen both made it to their latest releases a few days ago: https://github.com/NixOS/nixpkgs/pull/343743
