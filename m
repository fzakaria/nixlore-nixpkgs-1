From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: use listsAsDuplicateKeys for settings
Date: Wed, 02 Oct 2024 13:03:08 +0000
Message-ID: <345121.c2388592976@nixpkgs.nixlore.dev>
In-Reply-To: <345121@nixpkgs.nixlore.dev>
References: <345121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345121#issuecomment-2388592976
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit confused why you think that. It'd be the custom option's entire purpose to facilitate making multiple commands/scripts run after another in a well-defined manner.

Your solution combines multiple scripts into one big script to be run by gamemode. However, it does not allow having multiple, distinct scripts to be run by gamemode, each with their own timeout.
