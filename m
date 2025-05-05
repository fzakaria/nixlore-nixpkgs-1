From: "LoCrealloc" <LoCrealloc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/modules/services/networking/cloudflared-managed.nix
Date: Mon, 05 May 2025 08:16:01 +0000
Message-ID: <404270.c2850240480@nixpkgs.nixlore.dev>
In-Reply-To: <404270@nixpkgs.nixlore.dev>
References: <404270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404270#issuecomment-2850240480
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see. Thank you for clarifying. The best solution would probably just be to add an option to the module which allows the user to specify a token (or file to a token). The module could then look whether the credentialsfile or the token exists and decide therefore which mechanism to use.
