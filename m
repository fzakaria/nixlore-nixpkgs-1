From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defold: init at 1.10.1
Date: Thu, 22 May 2025 21:21:15 +0000
Message-ID: <408992.c2902601514@nixpkgs.nixlore.dev>
In-Reply-To: <408992@nixpkgs.nixlore.dev>
References: <408992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408992#issuecomment-2902601514
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a FYI, Defold has this bad habit of updating their builds after a release  occasionally, breaking the checksums (I used to maintain a nix script for Defold in my own config for a while and this kept happening), for a somewhat recent example see this: https://github.com/defold/defold/releases/tag/1.9.8

This could probably be avoided by building it from source instead of relying on their releases
