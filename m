From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: use listsAsDuplicateKeys for settings
Date: Sat, 28 Sep 2024 16:00:04 +0000
Message-ID: <345121.c2380719249@nixpkgs.nixlore.dev>
In-Reply-To: <345121@nixpkgs.nixlore.dev>
References: <345121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345121#issuecomment-2380719249
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You'd then just write a shell script for each which runs all the given commands.

Yeah, that's what I tried doing as a local stopgap [here](https://github.com/MithicSpirit/nixos/blob/8c59411a63d198040690d8d8331bbe8b617f8954/host/gaming/default.nix), although I think joining the strings with `\n  ` would be better.
