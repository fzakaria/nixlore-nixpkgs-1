From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [regression] GNOME 47: XKB `caps:backspace` is broken
Date: Tue, 04 Mar 2025 09:15:58 +0000
Message-ID: <362118.c2696767198@nixpkgs.nixlore.dev>
In-Reply-To: <362118@nixpkgs.nixlore.dev>
References: <362118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362118#issuecomment-2696767198
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should be okay. Feel free to open a PR here https://github.com/NixOS/nixpkgs/blob/a18088ecf46bc618dc2fec64636f3743d654e0c8/pkgs/servers/x11/xorg/overrides.nix#L642
