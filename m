From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: refactoring of `package` option
Date: Thu, 21 Dec 2023 04:28:47 +0000
Message-ID: <267261.r1792170159@nixpkgs.nixlore.dev>
In-Reply-To: <267261@nixpkgs.nixlore.dev>
References: <267261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267261#pullrequestreview-1792170159
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works on my machine with sway and swayfx (which is wrapped since #273762). 
Code also LGTM.
I stumbled a bit over the `apply` argument to `mkOption`, but it seems to be just yet another underdocumented part of NixOS.

Reviewed-by: quantenzitrone <quantenzitrone@users.noreply.github.com>
