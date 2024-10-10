From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libclc: move from aliases into all-packages
Date: Thu, 10 Oct 2024 17:03:16 +0000
Message-ID: <347771.c2405629336@nixpkgs.nixlore.dev>
In-Reply-To: <347771@nixpkgs.nixlore.dev>
References: <347771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347771#issuecomment-2405629336
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wasn't sure if we want latest for libclc or just the default set so I have it use the default set.

We definitely want default.  Remember that _latest is not supposed to be used in Nixpkgs, which is why it's in aliases.nix.
