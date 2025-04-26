From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] maintainers: add serpent213
Date: Sat, 26 Apr 2025 19:10:00 +0000
Message-ID: <402050.c2832538516@nixpkgs.nixlore.dev>
In-Reply-To: <402050@nixpkgs.nixlore.dev>
References: <402050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402050#issuecomment-2832538516
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding just the maintainer entry on its own will.. leave an unused maintainer entry in the list, at least for the moment.

You can add this entry in the same PR that you are adding the package in, just keep it as a separate commit upfront.

This is also what's meant in https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer.
