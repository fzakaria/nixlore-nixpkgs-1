From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: `proton` (built from source)
Date: Wed, 21 May 2025 10:02:02 +0000
Message-ID: <409340.c2897369996@nixpkgs.nixlore.dev>
In-Reply-To: <409340@nixpkgs.nixlore.dev>
References: <409340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409340#issuecomment-2897369996
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look at this and it appears that Proton is designed to only build inside a containerized environment like Docker and Podman, and I don't know how feasible it is to patch that out. In theory the Nix sandbox should serve a similar function to Docker and Podman, but it might require a lot of workarounds
