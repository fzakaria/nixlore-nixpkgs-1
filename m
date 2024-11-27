From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-rebuild-ng: implement `--target-host`
Date: Wed, 27 Nov 2024 12:58:36 +0000
Message-ID: <359097.c2503816398@nixpkgs.nixlore.dev>
In-Reply-To: <359097@nixpkgs.nixlore.dev>
References: <359097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359097#issuecomment-2503816398
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a commit to simplify how the Nix arguments are declared. Instead of needing to group them twice, now we are using the Argparse groups to group the arguments. This avoid declaration of the groups twice.
