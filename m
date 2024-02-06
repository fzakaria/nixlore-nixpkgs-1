From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.systemd-manager outdated and crashes in Gnome 45.2 Wayland
Date: Tue, 06 Feb 2024 20:36:51 +0000
Message-ID: <279638.c1930710887@nixpkgs.nixlore.dev>
In-Reply-To: <279638@nixpkgs.nixlore.dev>
References: <279638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279638#issuecomment-1930710887
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintaining an extension like this should be as simple as increasing the version number when a new release exists, given it's lack of external dependencies or nixos-specific quirks that need to be patched (there may be some out there).

What I meant by not mantaining it is that I do not actively use it within my setup. And I assume these manually packaged ones would need at least a "reference" mantainer to keep it in check and direct issues to.
