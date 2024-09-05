From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.kaleido: init at 0.2.1
Date: Thu, 05 Sep 2024 19:33:22 +0000
Message-ID: <339136.c2332490524@nixpkgs.nixlore.dev>
In-Reply-To: <339136@nixpkgs.nixlore.dev>
References: <339136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339136#issuecomment-2332490524
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn’t quite call that an impurity. libGL itself is libglvnd, a perfectly pure, standard, Nix‐packaged library. That library happens to delegate to a system OpenGL driver at runtime, which I would say makes it late‐bound, rather than impure per se; the properties of the Nix build aren’t being violated at any point.

`libglvnd`'s `.so`s have `RPATH`s that contain paths outside of `/nix/store`.
