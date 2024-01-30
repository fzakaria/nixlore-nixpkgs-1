From: "johannwagner" <johannwagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/strongswan-swanctl: add includes option for secrets
Date: Tue, 30 Jan 2024 10:40:12 +0000
Message-ID: <284742.r1850848249@nixpkgs.nixlore.dev>
In-Reply-To: <284742@nixpkgs.nixlore.dev>
References: <284742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284742#pullrequestreview-1850848249
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We need to include the `includes` into the restart triggers, otherwise updated secrets are not applied.

Edit: We discussed this and this is a limitation of our used secrets module. We need to solve this problem in the secrets module.
