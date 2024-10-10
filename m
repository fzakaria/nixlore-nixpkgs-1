From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.furl
Date: Thu, 10 Oct 2024 16:40:24 +0000
Message-ID: <347682.c2405586044@nixpkgs.nixlore.dev>
In-Reply-To: <347682@nixpkgs.nixlore.dev>
References: <347682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347682#issuecomment-2405586044
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks jupyterlab, i.e., `nix-shell -p python3 python310Packages.jupyterlab` runs into above error.

Use `python3Packages.jupyterlab` instead.
Also, you should use `python3.withPackages (ps: [ ps.jupyterlab ])`.
