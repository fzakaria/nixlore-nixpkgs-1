From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] net-tools: rename from nettools
Date: Fri, 20 Jun 2025 12:45:52 +0000
Message-ID: <416056.c2991458510@nixpkgs.nixlore.dev>
In-Reply-To: <416056@nixpkgs.nixlore.dev>
References: <416056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416056#issuecomment-2991458510
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why this causes as many darwin rebuilds. They were already there before cabal2nix was bumped, so unrelated to that. I  went through the diff once, and nothing stood out.
