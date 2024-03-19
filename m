From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get GHC 9.8 working on M3 macs
Date: Tue, 19 Mar 2024 11:37:46 +0000
Message-ID: <296909.c2006953584@nixpkgs.nixlore.dev>
In-Reply-To: <296909@nixpkgs.nixlore.dev>
References: <296909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296909#issuecomment-2006953584
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have very much knowledge about darwin or GHC bootstrapping, but I doubt we want to use a non-binary distribution for bootstrapping on darwin. Why not simply update the 9.6.3 binary to 9.6.4?
