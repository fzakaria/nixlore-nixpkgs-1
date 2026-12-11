From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: Add missing network options to type checker
Date: Fri, 11 Dec 2026 23:22:39 +0000
Message-ID: <506245.rc4895210840@nixpkgs.nixlore.dev>
In-Reply-To: <506245.rc4816342302@nixpkgs.nixlore.dev>
References: <506245@nixpkgs.nixlore.dev> <506245.rc4816342302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506245#discussion_r4895210840
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1454,6 +1459,7 @@ let
>          (assertValueOneOf "FastOpenNoCookie" boolValues)
>          (assertByteFormat "MTUBytes")
>          (assertByteFormat "TCPAdvertisedMaximumSegmentSize")
> +        (assertInt "TCPRetransmissionTimeoutSec")

Systemd fixed this issue.
