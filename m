From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repart-image: remove --map-root-user flag from unshare
Date: Sun, 26 May 2024 16:55:30 +0000
Message-ID: <314890.c2132284758@nixpkgs.nixlore.dev>
In-Reply-To: <314890@nixpkgs.nixlore.dev>
References: <314890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314890#issuecomment-2132284758
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also pass the system config into `repart-image.nix` and still include the flag when the build and host platforms are the same, but i thought I would try this first, since it isn't clear to me why the `--map-root-user` flag is required. Everything seems to be working fine without it
