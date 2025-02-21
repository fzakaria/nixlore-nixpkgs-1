From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vale-ls: path to vale is hardcoded
Date: Fri, 21 Feb 2025 15:25:59 +0000
Message-ID: <383832.c2674848959@nixpkgs.nixlore.dev>
In-Reply-To: <383832@nixpkgs.nixlore.dev>
References: <383832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383832#issuecomment-2674848959
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is your motivation that you want to use Nix to declaratively specify the vale config to be used in vale-ls or do you have other reasons too? Because in that case it might be easier to handle on the vale side, maybe with a nixos module.
