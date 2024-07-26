From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: `allowUnreproducibleOptimizations` nixpkgs config option
Date: Fri, 26 Jul 2024 18:19:09 +0000
Message-ID: <330124.c2253256003@nixpkgs.nixlore.dev>
In-Reply-To: <330124@nixpkgs.nixlore.dev>
References: <330124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330124#issuecomment-2253256003
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has potential of causing huge builds. Maybe it would be better to combine this with `impureUseNativeOptimizations` for more performance gain?
