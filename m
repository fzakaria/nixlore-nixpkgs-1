From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: symlink derper to the out/bin path
Date: Tue, 15 Oct 2024 14:18:04 +0000
Message-ID: <348749.c2414056477@nixpkgs.nixlore.dev>
In-Reply-To: <348749@nixpkgs.nixlore.dev>
References: <348749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348749#issuecomment-2414056477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea was that derper does not get installed all the time because you only need it in specific scenarios. If we want to install it all the time, we might as well drop the complexity by the extra output.
