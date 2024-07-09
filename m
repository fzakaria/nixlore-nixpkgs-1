From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: re-use most from tailscale package
Date: Tue, 09 Jul 2024 14:08:39 +0000
Message-ID: <324555.c2217843622@nixpkgs.nixlore.dev>
In-Reply-To: <324555@nixpkgs.nixlore.dev>
References: <324555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324555#issuecomment-2217843622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the ldflags inherit again, as that would trigger an eval error.
