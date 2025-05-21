From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-screenshot: Window capture crashes immediatelly
Date: Wed, 21 May 2025 16:15:40 +0000
Message-ID: <409441.c2898525588@nixpkgs.nixlore.dev>
In-Reply-To: <409441@nixpkgs.nixlore.dev>
References: <409441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409441#issuecomment-2898525588
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! Can you run the following commands?
```
nix eval .#nixosConfigurations.<HOST>.config.xdg.portal.configPackages

nix eval .#nixosConfigurations.<HOST>.config.xdg.portal.extraPortals
```
