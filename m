From: "caffineehacker" <caffineehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: add option for cert.pem and use dynamic user
Date: Fri, 14 Mar 2025 17:52:08 +0000
Message-ID: <383499.c2725383881@nixpkgs.nixlore.dev>
In-Reply-To: <383499@nixpkgs.nixlore.dev>
References: <383499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383499#issuecomment-2725383881
X-GitHub-Login: caffineehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks to have broken configs that previously set credentialsFile and ingress. Now the configs will give the error "Cloudflare Tunnel <tunnelId> has a declarative configuration, but no certificate file was defined." I'm not sure why we would need a certificateFile if a credentialsFile is provided.
