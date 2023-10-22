From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feat: Add catchuptvandmore and dependencies
Date: Sun, 22 Oct 2023 21:30:05 +0000
Message-ID: <262693.c1774204051@nixpkgs.nixlore.dev>
In-Reply-To: <262693@nixpkgs.nixlore.dev>
References: <262693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262693#issuecomment-1774204051
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `passthru.updateScript` is documented [here](https://nixos.org/manual/nixpkgs/unstable/)
- `passthru.pythonPath` is a specific to `kodi.packages` packages and "documented" [here](https://github.com/NixOS/nixpkgs/blob/5550a85a087c04ddcace7f892b0bdc9d8bb080c8/pkgs/applications/video/kodi/wrapper.nix#L12)... better documentation wasn't much of a priority for me because not many people were contributing to `kodi` up until recently

if you take a look at:
- the "documentation" i linked above
- the source code of the dependencies you packaged
- the `pythonPath` that i set for the dependencies you packaged

i think you will understand very clearly what `pythonPath` is for... though if you don't please let me know and i can try to improve upon the explanation
