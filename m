From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild error when using Fish due to env variables
Date: Thu, 21 Mar 2024 12:26:17 +0000
Message-ID: <297651.c2012149671@nixpkgs.nixlore.dev>
In-Reply-To: <297651@nixpkgs.nixlore.dev>
References: <297651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297651#issuecomment-2012149671
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-rebuild build-vm -I nixos-config=./configuration

The above should be

`nixos-rebuild build-vm -I nixos-config=./configuration.nix`
