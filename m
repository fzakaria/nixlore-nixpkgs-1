From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sabnzbd: Process failes with INVALIDARGUMENT error
Date: Mon, 23 Jun 2025 14:26:58 +0000
Message-ID: <419012.c2996716369@nixpkgs.nixlore.dev>
In-Reply-To: <419012@nixpkgs.nixlore.dev>
References: <419012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419012#issuecomment-2996716369
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't actually use any of the options besides `enable`. Seems like we should remove `openFirewall` if we're not going to manage the config itself. It's making an assumption that the [port is 8080](https://github.com/NixOS/nixpkgs/blob/4206c4cb56751df534751b058295ea61357bbbaa/nixos/modules/services/networking/sabnzbd.nix#L85)
