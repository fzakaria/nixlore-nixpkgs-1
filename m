From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Fri, 06 Jun 2025 20:54:34 +0000
Message-ID: <414394.rc2132897683@nixpkgs.nixlore.dev>
In-Reply-To: <414394.rc2131571775@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev> <414394.rc2131571775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#discussion_r2132897683
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/refind/refind.nix b/nixos/modules/system/boot/loader/refind/refind.nix

You could take a look at how Lanzaboote signs the UKIs/kernels.

We at Limine have a pretty solid initial self signed secureboot setup, I'd say. Obviously there are room for future improvements. 

Note this doesn't mean it SHOULD BE done as part of this PR. I am perfectly fine with it being worked on in a future improvements PR.
