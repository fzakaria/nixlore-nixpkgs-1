From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: `withPackages` doesn't work with Doom Emacs
Date: Sun, 19 Nov 2023 09:27:58 +0000
Message-ID: <267548.c1817799184@nixpkgs.nixlore.dev>
In-Reply-To: <267548@nixpkgs.nixlore.dev>
References: <267548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267548#issuecomment-1817799184
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, `emacs.pkgs.withPackages` works fine with doom. But I have to remind myself to run `doom sync` whenever I have new packages given to `withPackages`. Maybe try to `doom install` with an empty emacs, as you already did, and then `doom sync` afterwards with your package filled emacs.
