From: "DDoSolitary" <DDoSolitary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Any way for LD_LIBRARY_PATH to *not* break nix-env's absolute paths for dynamic libs
Date: Fri, 19 Jul 2024 11:56:09 +0000
Message-ID: <327854.c2238983436@nixpkgs.nixlore.dev>
In-Reply-To: <327854@nixpkgs.nixlore.dev>
References: <327854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327854#issuecomment-2238983436
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I took the idea of using LD_AUDIT modules mentioned in https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1995469926 and wrote an audit module to force ld.so to search DT_RUNPATH before LD_LIBRARY_PATH

https://github.com/DDoSolitary/ld-audit-prefer-runpath
