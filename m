From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-gnome-theme: init at 131
Date: Sat, 05 Oct 2024 15:39:09 +0000
Message-ID: <314231.c2395095981@nixpkgs.nixlore.dev>
In-Reply-To: <314231@nixpkgs.nixlore.dev>
References: <314231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314231#issuecomment-2395095981
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Squashed all commits into one, updated the version. But I don't know how to pass `nixfmt-check`. I've run the command, but there are no changes.

If you're using flakes
`nix run nixpkgs#nixfmt-rfc-style path to package.nix here`

Also, for the description of the package, please follow the conventions:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
