From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tailscale: use buildGoModule and enable tests
Date: Fri, 07 Mar 2025 18:45:48 +0000
Message-ID: <386492.c2707171280@nixpkgs.nixlore.dev>
In-Reply-To: <386492@nixpkgs.nixlore.dev>
References: <386492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386492#issuecomment-2707171280
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin has issues if executed in a sandbox: 

- https://github.com/NixOS/nixpkgs/issues/387340

I'm preparing a PR to resolve this.
