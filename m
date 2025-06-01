From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stash: fix mutableSettings logic
Date: Sun, 01 Jun 2025 00:39:51 +0000
Message-ID: <408198.c2926137658@nixpkgs.nixlore.dev>
In-Reply-To: <408198@nixpkgs.nixlore.dev>
References: <408198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408198#issuecomment-2926137658
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This stash module surprises me, it is way too over complicated with settings that should've been a `default = lib.mkDefault {...};`, and I'm surprised this bug passed through a half year long review. Thanks for the fix
