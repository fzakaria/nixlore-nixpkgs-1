From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/packages/opengl: clarify that `LD_LIBRARY_PATH` should not include `libglvnd`
Date: Fri, 19 Jul 2024 19:26:57 +0000
Message-ID: <328498.c2239979002@nixpkgs.nixlore.dev>
In-Reply-To: <328498@nixpkgs.nixlore.dev>
References: <328498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328498#issuecomment-2239979002
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guibou What's the best practice using `libglvnd`? 
1. Should it be added to `/run/opengl-driver` on NixOS?
2. Should it be added to `LD_LIBRARY_PATH` on other Linux distribution?
3. Should it be added to nix binaries' `RUNPATH`?
