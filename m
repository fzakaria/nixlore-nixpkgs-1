From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/nix: convert buildMachines to an attrset to allow overriding
Date: Fri, 21 Jun 2024 07:43:16 +0000
Message-ID: <321305.c2182190958@nixpkgs.nixlore.dev>
In-Reply-To: <321305@nixpkgs.nixlore.dev>
References: <321305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321305#issuecomment-2182190958
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is there a need for ordering?

The nix manual suggests `speedFactor` should work as a preference system, so I'm a bit confused about where the order does matter...
