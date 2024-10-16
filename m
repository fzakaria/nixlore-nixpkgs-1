From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma,prisma-engines: 5.18.0 -> 5.21.0
Date: Wed, 16 Oct 2024 17:46:43 +0000
Message-ID: <348844.c2417504839@nixpkgs.nixlore.dev>
In-Reply-To: <348844@nixpkgs.nixlore.dev>
References: <348844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348844#issuecomment-2417504839
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, pointing an older version of the CLI to the newer engines won't change the version of the CLI.

If you `nix-build -A prisma && ./result/bin/prisma version`, you'll see 5.21.0 as expected. If your `prisma` is installed with npm, you need to update it that way as well.
