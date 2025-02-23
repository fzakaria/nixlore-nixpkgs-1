From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Sun, 23 Feb 2025 15:23:47 +0000
Message-ID: <384099.r2635630231@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#pullrequestreview-2635630231
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to discuss this with the rest of the package maintainers / Nix team.
A possible alternative that's worth considering is to add a `nix-cli` alias which represents exactly that part and not the greater interface area that the Nix _implementation_ has, including the "unstable" C++ API and the in progress C API.
