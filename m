From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Sun, 28 Jul 2024 12:17:10 +0000
Message-ID: <310474.c2254498517@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2254498517
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gador todesk's service won't work on other directory. The config file won't be saved. We should simulate a environment that /opt/todesk exist.

This is what `buildFHSenv` does. BTW it uses `bubblewrap` [under the hood](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhsenv-bubblewrap/default.nix)
