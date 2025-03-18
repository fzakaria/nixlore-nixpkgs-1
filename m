From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: fix AGPL issues
Date: Tue, 18 Mar 2025 13:53:26 +0000
Message-ID: <390944.c2733338219@nixpkgs.nixlore.dev>
In-Reply-To: <390944@nixpkgs.nixlore.dev>
References: <390944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390944#issuecomment-2733338219
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/actions/runs/13922832734/job/38959941508?pr=390944 (nixfmt) failed. by the way, can we add withGhostscript or something on package like [this](https://github.com/NixOS/nixpkgs/blob/88a55dffa4d44d294c74c298daf75824dc0aafb5/pkgs/by-name/te/tetrio-desktop/package.nix#L9)?

why? the chain adjustment is neceesary for "doCheck=true" in between the dependencies and evaluation of the nix dependency tree only, however once the dependencies are build no check execution is required. This is IMHO overhead
