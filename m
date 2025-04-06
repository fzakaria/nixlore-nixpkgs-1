From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arc-browser: package is not codesigned
Date: Sun, 06 Apr 2025 20:32:25 +0000
Message-ID: <396620.c2781641630@nixpkgs.nixlore.dev>
In-Reply-To: <396620@nixpkgs.nixlore.dev>
References: <396620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396620#issuecomment-2781641630
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, when installing a program with Nix, you can't retain the code signature, so if you rely on that, AFAIK, you're out of luck :/

For example iTerm 2 has same issue:

https://github.com/NixOS/nixpkgs/blob/0f1a7dd1df5b68e7e39c2c47fdaae214d0108a47/pkgs/by-name/it/iterm2/package.nix#L8-L9
