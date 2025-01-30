From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.15.0 -> 2.16.0
Date: Thu, 30 Jan 2025 01:35:17 +0000
Message-ID: <375309.c2623325565@nixpkgs.nixlore.dev>
In-Reply-To: <375309@nixpkgs.nixlore.dev>
References: <375309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375309#issuecomment-2623325565
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great catch! I wonder why that bit does not use `patchShebangs`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/patch-shebangs.sh#L25

thanks, I'll add it.
