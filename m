From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: use `pathWith` for `intermediatePasswordFile`
Date: Sun, 23 Feb 2025 03:51:40 +0000
Message-ID: <382214.r2635404877@nixpkgs.nixlore.dev>
In-Reply-To: <382214@nixpkgs.nixlore.dev>
References: <382214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382214#pullrequestreview-2635404877
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking good thanks for the improvements. Tests is working. The pathWith also fails if i give a path to a file in the nix-store on purpose so removing the assertion is nice.

Reviewed-by: hsjobeki <hsjobeki@users.noreply.github.com>
