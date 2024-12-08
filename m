From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: add libsForQt5.kio to propogatedBuildInputs
Date: Sun, 08 Dec 2024 16:14:43 +0000
Message-ID: <362949.c2526203098@nixpkgs.nixlore.dev>
In-Reply-To: <362949@nixpkgs.nixlore.dev>
References: <362949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362949#issuecomment-2526203098
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, I looked into the GNOME module and didn't find it set anything particularly relevant here. I also switched to GNOME myself and reproduced the error perfectly.

I didn't intend to suggest to suggest that the solution will be retrieved from imitating something done in the GNOME NixOS module, but rather, the Plasma 6 module, which uses `kio` for all kinds of purposes.

> Also, I am not using dolphin and don't have it installed. The dial dialog isn't provided by Dolphin as far as I know.

So which program is supposed to provide a file dialog in the desktop environment you are using? Is there any other graphical program that uses Qt and with which you are capable of opening such a file dialog?
