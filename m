From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] <lisp>.buildASDFSystem: allow overloading wrapLisp defaults
Date: Sat, 08 Jun 2024 13:35:39 +0000
Message-ID: <278664.c2156039739@nixpkgs.nixlore.dev>
In-Reply-To: <278664@nixpkgs.nixlore.dev>
References: <278664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278664#issuecomment-2156039739
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the Nix build of SBCL now supports a `NIX_SBCL_DYNAMIC_SPACE_SIZE` envvar. It's not a general fix but it should help with your particular case.
