From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghostty: marked as broken on Darwin/macOS
Date: Tue, 11 Mar 2025 19:46:00 +0000
Message-ID: <388984.c2715520723@nixpkgs.nixlore.dev>
In-Reply-To: <388984@nixpkgs.nixlore.dev>
References: <388984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388984#issuecomment-2715520723
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, it's still impossible to build Ghostty on Darwin purely from Nix. There are also a number of features that require a signed application bundle so that means that Darwin builds from Nix may _never_ happen.
