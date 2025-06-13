From: "joshprk" <joshprk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: fix fish db does not exist error
Date: Fri, 13 Jun 2025 14:51:47 +0000
Message-ID: <408910.c2970650914@nixpkgs.nixlore.dev>
In-Reply-To: <408910@nixpkgs.nixlore.dev>
References: <408910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408910#issuecomment-2970650914
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it relies on nix-channels, from what I tested it relies on nix-index to be enabled. I thought of handling the missing file in command-not-found explicitly but opted against it as it would not be good for a tool to fail silently and we must return 127 if the command is not available.
