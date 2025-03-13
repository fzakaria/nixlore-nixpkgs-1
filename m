From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug Report: Freetube Not Available on aarch64-apple-darwin
Date: Thu, 13 Mar 2025 20:52:31 +0000
Message-ID: <389434.c2722665770@nixpkgs.nixlore.dev>
In-Reply-To: <389434@nixpkgs.nixlore.dev>
References: <389434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389434#issuecomment-2722665770
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was meant that the package code contains a comment that Darwin is marked as broken due to some naming stuff and referring to https://github.com/NixOS/nixpkgs/pull/384596#issuecomment-2677141349

See https://github.com/NixOS/nixpkgs/blob/80bebbf76305eb85a559306067185d64db136773/pkgs/by-name/fr/freetube/package.nix#L114
