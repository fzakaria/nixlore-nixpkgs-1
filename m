From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adding some new vim plugins
Date: Sun, 03 Nov 2024 12:26:20 +0000
Message-ID: <353253.c2453410001@nixpkgs.nixlore.dev>
In-Reply-To: <353253@nixpkgs.nixlore.dev>
References: <353253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353253#issuecomment-2453410001
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, ensure that there is exactly one commit per plugin.
Each commit should modify both `vim-plugin-names` and `generated.nix`.
Also, you don't necessarily need to sort the `generated.nix` file.
