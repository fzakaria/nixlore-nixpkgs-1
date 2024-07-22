From: "Sntx626" <Sntx626@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Mon, 22 Jul 2024 18:15:29 +0000
Message-ID: <264454.c2243543326@nixpkgs.nixlore.dev>
In-Reply-To: <264454@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#issuecomment-2243543326
X-GitHub-Login: Sntx626
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajmasia I've opened up another PR to address your missing dir issues: https://github.com/nyabinary/nixpkgs/pull/5

> When the service starts, the network is offline and Portmaster cannot finish its configuration.

What do you mean with that? Does Portmaster block connections to the internet? I started normally for me and when opening the webui I got a wizard guiding me through initial setup.
