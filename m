From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zed Editor package can't use language servers
Date: Wed, 06 Nov 2024 12:11:47 +0000
Message-ID: <309662.c2459588067@nixpkgs.nixlore.dev>
In-Reply-To: <309662@nixpkgs.nixlore.dev>
References: <309662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309662#issuecomment-2459588067
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that zed will check PATH for a node.js installation before downloading its own ([as of 0.155.2](https://zed.dev/releases/stable/0.155.2)), maybe we should wrap zed to bring in node from nixpkgs? That should solve the problem for node-based language servers (and copilot & prettier).
