From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: add option for cert.pem and use dynamic user
Date: Sat, 15 Mar 2025 17:22:05 +0000
Message-ID: <383499.c2726802133@nixpkgs.nixlore.dev>
In-Reply-To: <383499@nixpkgs.nixlore.dev>
References: <383499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383499#issuecomment-2726802133
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latter two is because it is now unnecessary, in theory, since the file is copied there by systemd from the path given by the config, and it can be owned by root only. There are several other services in NixOS that work this way, is it not compatible with your set up? In my case, all I had to do was remove the chown settings
