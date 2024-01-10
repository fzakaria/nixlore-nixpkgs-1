From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: Check if all nix files are parseable
Date: Wed, 10 Jan 2024 08:36:56 +0000
Message-ID: <279892.c1884403933@nixpkgs.nixlore.dev>
In-Reply-To: <279892@nixpkgs.nixlore.dev>
References: <279892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279892#issuecomment-1884403933
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point we probably replace this with a nix formatting check (https://github.com/NixOS/rfcs/pull/166). But since it looks like the reference implementation is done in haskell, it might take another year before they manage to finish.
