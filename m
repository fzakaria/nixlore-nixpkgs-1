From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-scripts: just don't depend on Nix
Date: Tue, 01 Apr 2025 13:43:49 +0000
Message-ID: <395147.c2769412103@nixpkgs.nixlore.dev>
In-Reply-To: <395147@nixpkgs.nixlore.dev>
References: <395147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395147#issuecomment-2769412103
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only source of the infrec on git-lfs is Ruby, as far as I can tell. We can probably special case that?
