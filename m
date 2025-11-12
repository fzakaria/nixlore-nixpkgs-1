From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia.withPackages fails when installing Flux
Date: Wed, 12 Nov 2025 09:16:39 +0000
Message-ID: <346179.c3520892152@nixpkgs.nixlore.dev>
In-Reply-To: <346179@nixpkgs.nixlore.dev>
References: <346179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346179#issuecomment-3520892152
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a machine with NVIDIA `nix-shell -p 'julia.withPackages ["Flux"]'` runs without an issue on unstable. Is this issue still persists?
