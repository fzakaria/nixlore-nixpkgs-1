From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XIVLauncher doesn't have access to GameMode
Date: Mon, 09 Mar 2026 23:18:55 +0000
Message-ID: <317406.c4027551742@nixpkgs.nixlore.dev>
In-Reply-To: <317406@nixpkgs.nixlore.dev>
References: <317406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317406#issuecomment-4027551742
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's possible for a package to see if a module is enabled, so contributing your code as-is won't work. It would have to be in a module that adds Gamemode to the FHS environment depending on whether the Gamemode module is enabled.
