From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl2-compat: minor improvements
Date: Wed, 07 May 2025 17:29:37 +0000
Message-ID: <404501.c2859471912@nixpkgs.nixlore.dev>
In-Reply-To: <404501@nixpkgs.nixlore.dev>
References: <404501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404501#issuecomment-2859471912
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, makes review much more manageable! Specifically, i am worried about `pkgsCross` now that you "simplified" the check logic.
