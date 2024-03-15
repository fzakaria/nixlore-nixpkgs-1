From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python312Packages.robomachine: normalize pname"
Date: Fri, 15 Mar 2024 10:22:32 +0000
Message-ID: <296048.c1999355433@nixpkgs.nixlore.dev>
In-Reply-To: <296048@nixpkgs.nixlore.dev>
References: <296048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296048#issuecomment-1999355433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh#L81 which stays in direct contrast on how we normalise pname. Please see #296117 for a proper fix. I tested this locally and it fixed the build failure, too.
