From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: set services.postgresql.package in remote-databases test
Date: Thu, 19 Jun 2025 07:58:27 +0000
Message-ID: <417821.c2987115333@nixpkgs.nixlore.dev>
In-Reply-To: <417821@nixpkgs.nixlore.dev>
References: <417821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417821#issuecomment-2987115333
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftr, I thought about "why don't we restore the previous default for postgresql's package option?". This would be bad for all efforts in the direction of only including modules when required, see for example #401751, https://github.com/NixOS/rfcs/pull/22 and https://discourse.nixos.org/t/a-look-at-nixos-nixpkgs-evaluation-times-over-the-years/65114. Unless the module is enabled, its config values should not be depended on.
