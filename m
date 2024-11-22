From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Fri, 22 Nov 2024 16:26:02 +0000
Message-ID: <356622.c2494150442@nixpkgs.nixlore.dev>
In-Reply-To: <356622@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#issuecomment-2494150442
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I'm just seeing that the editorconfig check is failing, and nixfmt doesn't fix that. You fixed some whitespace issues but there are 2 tabs which it doesn't like. To convert tabs to 2 spaces you can run `sed -i 's/\t/  /g' pkgs/by-name/py/pyfa/package.nix` and then you should run the nixfmt command as before. I'm happy to help with configuring this in your editor to not have these issues in the future, I just don't know what you're using :)
