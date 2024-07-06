From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `turtle` pkg's nautilus integration does not work on NixOS inside a nix-shell
Date: Sat, 06 Jul 2024 05:29:03 +0000
Message-ID: <319958.c2211651135@nixpkgs.nixlore.dev>
In-Reply-To: <319958@nixpkgs.nixlore.dev>
References: <319958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319958#issuecomment-2211651135
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream also made a small mistake: they didn't add dbus-python to the declared dependencies. This is fixed in 0.9.
