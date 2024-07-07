From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: unvendor llama.cpp
Date: Sun, 07 Jul 2024 19:37:00 +0000
Message-ID: <323672.c2212548026@nixpkgs.nixlore.dev>
In-Reply-To: <323672@nixpkgs.nixlore.dev>
References: <323672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323672#issuecomment-2212548026
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I extracted out the building of the different llama.cpp servers in my derivation for intel arc gpu's. It worked quite well:
https://github.com/MordragT/nixos/blob/a4097bb1d7661cf67761bca560acf713ed2f72d1/pkgs/by-name/ollama-sycl/default.nix
