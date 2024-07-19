From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/packages/opengl: clarify that `LD_LIBRARY_PATH` should not include `libglvnd`
Date: Fri, 19 Jul 2024 19:55:25 +0000
Message-ID: <328498.c2240023666@nixpkgs.nixlore.dev>
In-Reply-To: <328498@nixpkgs.nixlore.dev>
References: <328498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328498#issuecomment-2240023666
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just want to confirm if the existing document is correct

https://github.com/NixOS/nixpkgs/blob/10e7a3be03d0980bc4ef8934733aad09d8fd5388/doc/packages/opengl.section.md?plain=1#L13

Since nix binaries already have RUNPATH set to either `libGL` or `libglvnd`, I think `libglvnd` should not be added to `LD_LIBRARY_PATH` at runtime, right?
