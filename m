From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beetsPackages.extrafiles: move deprecation behind allowAliases
Date: Wed, 09 Apr 2025 06:57:25 +0000
Message-ID: <395778.c2788526447@nixpkgs.nixlore.dev>
In-Reply-To: <395778@nixpkgs.nixlore.dev>
References: <395778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395778#issuecomment-2788526447
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ones in aliase.nix are all hidden when `allowAliases = false`, and this is one of a rare few removals that are not behind that config option.
