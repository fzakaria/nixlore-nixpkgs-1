From: "lomenzel" <lomenzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luanti: null context when constructing CivetServer
Date: Thu, 20 Feb 2025 21:16:00 +0000
Message-ID: <383670.c2672700943@nixpkgs.nixlore.dev>
In-Reply-To: <383670@nixpkgs.nixlore.dev>
References: <383670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383670#issuecomment-2672700943
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

services.minetest-server should also set this port with the services.minetest-server.port. it is very confusing that it failes due to port 30000 being already used. 
luanti does not log the prometheus address and the nix package explicitly enables prometheus (its default off upstream)
