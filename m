From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vim: use full path in EDITOR environment variable
Date: Sun, 12 May 2024 23:02:51 +0000
Message-ID: <311114.r2051470747@nixpkgs.nixlore.dev>
In-Reply-To: <311114@nixpkgs.nixlore.dev>
References: <311114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311114#pullrequestreview-2051470747
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems reasonable. Plenty of stuff in NixOS assumes `/run/current-system`, though I don't see any existing uses in this kind of environment variable specifically.

Reviewed-by: Qyriad <Qyriad@users.noreply.github.com>
