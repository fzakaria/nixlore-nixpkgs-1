From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: support using system fonts in Steam interface
Date: Mon, 08 Apr 2024 16:53:27 +0000
Message-ID: <302591.c2043229078@nixpkgs.nixlore.dev>
In-Reply-To: <302591@nixpkgs.nixlore.dev>
References: <302591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302591#issuecomment-2043229078
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also it seems that it is not completely impossible to load Chinese fonts. Some Chinese users reported that they were once able to load the system's Chinese fonts correctly, although some games were still missing fonts. But after recent update it's broken again. This problem may be caused by steam incompatible with variable fonts.

The workaround they mentioned earlier is consistent with the changes you made in this PR: adding (non-variable) Chinese fonts to extraPackages.

I don't currently have steam installed on my computer, so I'm sorry I can't help you.

CC @A1ca7raz @ocfox @yilozt @oxalica @LostAttractor for reporting font problems in NixOS Chinese group.
