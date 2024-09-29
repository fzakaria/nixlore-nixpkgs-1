From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: use listsAsDuplicateKeys for settings
Date: Sun, 29 Sep 2024 01:12:36 +0000
Message-ID: <345121.c2381046317@nixpkgs.nixlore.dev>
In-Reply-To: <345121@nixpkgs.nixlore.dev>
References: <345121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345121#issuecomment-2381046317
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll have to look more into submodules to see if they work, but the issue I see with just adding high-level options is that it doesn't support having multiple start and end entries, and instead requires merging them all into one (either a script or a multiline string). I do agree that all the settings does feel overkill.
