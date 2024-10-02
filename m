From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: use listsAsDuplicateKeys for settings
Date: Wed, 02 Oct 2024 03:39:56 +0000
Message-ID: <345121.c2387565813@nixpkgs.nixlore.dev>
In-Reply-To: <345121@nixpkgs.nixlore.dev>
References: <345121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345121#issuecomment-2387565813
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's really one of the reasons I like the option of adding a custom option for this so much because it lets us set explicit rules for these specific settings that need to be handled in a special way rather than needing to meddle with the format in a way that also affects all other settings which don't have this property.

Adding a custom option for this does not allow setting the option multiple times in the .ini.
