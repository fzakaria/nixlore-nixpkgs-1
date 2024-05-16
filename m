From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/binfmt: added assertion to prevent emulation of current system
Date: Thu, 16 May 2024 12:39:33 +0000
Message-ID: <275485.c2115143895@nixpkgs.nixlore.dev>
In-Reply-To: <275485@nixpkgs.nixlore.dev>
References: <275485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275485#issuecomment-2115143895
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, this PR is broken, we should not use aliases within nixpkgs. `pkgs.system` is an alias for `pkgs.stdenv.hostPlatform.system`
