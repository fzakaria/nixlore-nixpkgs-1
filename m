From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/cloudflared-service: Add support for token based tunnels
Date: Mon, 05 May 2025 12:18:07 +0000
Message-ID: <404337.c2850812310@nixpkgs.nixlore.dev>
In-Reply-To: <404337@nixpkgs.nixlore.dev>
References: <404337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404337#issuecomment-2850812310
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> making it optional whether the user wants to care about keeping secret or not.

In my opinion the risk should be explicitly mentioned in the option description to inform users who are not aware 

> takes both path and a string value.

via different options privatekey or privatekeyfile if remember correctly 


here is an example of how you can implement assertion https://github.com/NixOS/nixpkgs/blob/17a47125fac72ec996f2c06189ba23be08afa4cd/nixos/modules/services/misc/forgejo.nix#L493
