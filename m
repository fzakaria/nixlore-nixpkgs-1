From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] image/repart: build image with buildPackages
Date: Mon, 18 Dec 2023 23:04:36 +0000
Message-ID: <275283.c1861830067@nixpkgs.nixlore.dev>
In-Reply-To: <275283@nixpkgs.nixlore.dev>
References: <275283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275283#issuecomment-1861830067
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I kinda feel like just using pkgs.callPackage instead of pkgs.buildPackages.callPackage here and instead putting stuff into nativeBuildInputs where necessary is better. I think it should work in this situation, at least. That’s just what I’d personally prefer though, not sure what’s best practice here.


I'm not able to get that to work, `ruff` always ends up rebuilding :thinking:
