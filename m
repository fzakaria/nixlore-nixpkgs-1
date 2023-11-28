From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bottles: Can't switch from "Library" to "Bottles" tab because `ca.desrt.dconf` dbus service is missing
Date: Tue, 28 Nov 2023 14:18:29 +0000
Message-ID: <270565.c1829934472@nixpkgs.nixlore.dev>
In-Reply-To: <270565@nixpkgs.nixlore.dev>
References: <270565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270565#issuecomment-1829934472
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chewblacka thanks for chiming in, your suggestion of `programs.dconf.enable = true;` did help the program operate.  I'll leave this up to the maintainers to close this off. 

Ideally from a user experience standpoint `guess if you need an option and which one` kinda sucks.  It would be better if dependant options could automatically be enabled or if wrappers could pop-up warnings prior to the program running that a dependency/option wasn't configured.
