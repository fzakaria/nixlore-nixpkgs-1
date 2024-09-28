From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: use listsAsDuplicateKeys for settings
Date: Sat, 28 Sep 2024 15:55:45 +0000
Message-ID: <345121.c2380718133@nixpkgs.nixlore.dev>
In-Reply-To: <345121@nixpkgs.nixlore.dev>
References: <345121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345121#issuecomment-2380718133
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No release note required but if it's really just the two and would be wrong for all other options, perhaps the route of adding an option would indeed be better.

You'd then just write a shell script for each which runs all the given commands.
