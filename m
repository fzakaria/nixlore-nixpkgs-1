From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/packages/opengl: clarify that `LD_LIBRARY_PATH` should not include `libglvnd`
Date: Fri, 19 Jul 2024 18:32:17 +0000
Message-ID: <328498.c2239880827@nixpkgs.nixlore.dev>
In-Reply-To: <328498@nixpkgs.nixlore.dev>
References: <328498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328498#issuecomment-2239880827
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, nix binaries should have a `RUNPATH` set to the nix version of `libglvnd`, so that `libglvnd` does not have to be present in `LD_LIBRARY_PATH`. @K900 Is it correct?
