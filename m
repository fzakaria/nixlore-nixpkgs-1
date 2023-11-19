From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: `withPackages` doesn't work with Doom Emacs
Date: Sun, 19 Nov 2023 02:39:35 +0000
Message-ID: <267548.c1817725116@nixpkgs.nixlore.dev>
In-Reply-To: <267548@nixpkgs.nixlore.dev>
References: <267548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267548#issuecomment-1817725116
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's be more practical.

We have a bug, namely, "doom and nixpkgs are not working together".

Supposing this is because Nixpkgs is the buggy part, the typical course of action is to reproduce this bug with a minimal configuration - extra points for one without doom.

If the buggy part is doom, we can't do much except maybe send a log file to the doom maintainers. 

(Iirc hlissner is a nixpkgs enthusiast, maybe they is interested.)
