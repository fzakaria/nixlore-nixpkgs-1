From: "bn-c" <bn-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/cloudflared-service: Add support for token based tunnels
Date: Mon, 05 May 2025 12:09:00 +0000
Message-ID: <404337.c2850790304@nixpkgs.nixlore.dev>
In-Reply-To: <404337@nixpkgs.nixlore.dev>
References: <404337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404337#issuecomment-2850790304
X-GitHub-Login: bn-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anpin  
I'm thinking LoC has a point, making it optional whether the user wants to care about keeping secret or not.  Aka, make the attribute takes both path and a string value. 

Like how wireguard does it: https://wiki.nixos.org/wiki/WireGuard
