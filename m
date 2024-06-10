From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard dont get updated during installer walkthrough
Date: Mon, 10 Jun 2024 14:37:26 +0000
Message-ID: <318785.c2158544652@nixpkgs.nixlore.dev>
In-Reply-To: <318785@nixpkgs.nixlore.dev>
References: <318785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318785#issuecomment-2158544652
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The DE in the installer itself has its own settings, so you'd have to set it there too. But probably this layout mismatch can be warned about.

FYI the gui installer is maintained at https://github.com/NixOS/calamares-nixos-extensions, so changes should be requested there
