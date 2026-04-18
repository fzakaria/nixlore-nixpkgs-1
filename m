From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: text missing in graphical windows
Date: Sat, 18 Apr 2026 22:45:23 +0000
Message-ID: <423694.c4274705342@nixpkgs.nixlore.dev>
In-Reply-To: <423694@nixpkgs.nixlore.dev>
References: <423694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423694#issuecomment-4274705342
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `rm -fr ~/.var/app/*/cache/fontconfig`.  This suggestion from https://github.com/NixOS/nixpkgs/issues/345517 helped me resolve [my problem](https://github.com/flathub/com.heroicgameslauncher.hgl/issues/277).
