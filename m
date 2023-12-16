From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnomeExtensions.gtk4-desktop-icons-ng-ding` broken on NixOS 23.11
Date: Sat, 16 Dec 2023 20:59:31 +0000
Message-ID: <274129.c1858929111@nixpkgs.nixlore.dev>
In-Reply-To: <274129@nixpkgs.nixlore.dev>
References: <274129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274129#issuecomment-1858929111
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, I think I'll have to delegate this up the competence chain, CC @jtojnar

But as far as I understand, `wrapGApp` only fixes shebangs, and if the code inside the script does something inappropriate it still needs to be patched manually. That's what the other extension does: its script internally does an `exec gjs` of which the path needs to be fixed.
