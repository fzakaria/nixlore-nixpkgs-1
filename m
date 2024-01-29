From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: budgie should be independent of cinnamon
Date: Mon, 29 Jan 2024 11:45:07 +0000
Message-ID: <282584.c1914525502@nixpkgs.nixlore.dev>
In-Reply-To: <282584@nixpkgs.nixlore.dev>
References: <282584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282584#issuecomment-1914525502
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also would probably be better to replace the path with
 `"${pkgs.cinnamon.cinnamon-gsettings-overrides}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas"` to prevent future breakage
