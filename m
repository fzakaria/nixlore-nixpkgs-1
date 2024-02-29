From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Thu, 29 Feb 2024 01:41:23 +0000
Message-ID: <291897.c1970239872@nixpkgs.nixlore.dev>
In-Reply-To: <291897@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#issuecomment-1970239872
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build was failing now as libgpiod is not available on darwin. Added check stdenv.isLinux to fix that.
