From: "blueglyph" <blueglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lightdm-gtk-greeter should use English layout on boot, not the one set in the installer
Date: Sun, 06 Oct 2024 14:33:21 +0000
Message-ID: <297958.c2395462295@nixpkgs.nixlore.dev>
In-Reply-To: <297958@nixpkgs.nixlore.dev>
References: <297958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297958#issuecomment-2395462295
X-GitHub-Login: blueglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's important that the greeter should use the specified layout. Otherwise, it's terribly confusing for the user who has to log in. That's what most distributions rightly do.

Firstly, I don't see why English should be arbitrarily a default. It's entirely subjective. Not everyone on the planet lives in the US or in the UK.

Secondly, yes, it does make perfect sense to use any of the available symbol on the keyboard in a password. It wouldn't make sense to use another layout's symbols, though.

What you need is a possibility to switch the layout, should you need to test an installer meant for another system in a VirtualBox, for example.
