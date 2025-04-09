From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beetsPackages.extrafiles: move deprecation behind allowAliases
Date: Wed, 09 Apr 2025 06:19:58 +0000
Message-ID: <395778.c2788394486@nixpkgs.nixlore.dev>
In-Reply-To: <395778@nixpkgs.nixlore.dev>
References: <395778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395778#issuecomment-2788394486
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because I don't want to get a huge list of warnings when i eval nixpkgs with `allowAliases = false`

I totally understand and sympathize, but I think that this should be solved in a more general manner. See:

- https://github.com/NixOS/nix/issues/10882

And links within.
