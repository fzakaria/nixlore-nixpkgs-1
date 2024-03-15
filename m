From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.robomachine: normalize pname
Date: Fri, 15 Mar 2024 10:04:16 +0000
Message-ID: <294823.c1999324947@nixpkgs.nixlore.dev>
In-Reply-To: <294823@nixpkgs.nixlore.dev>
References: <294823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294823#issuecomment-1999324947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I was looking at the wrong script, the correct one is which depends on pname which it shouldn't https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh#L81
