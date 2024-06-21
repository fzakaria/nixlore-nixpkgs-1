From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram set to nonexisting executable for some packages
Date: Fri, 21 Jun 2024 20:38:12 +0000
Message-ID: <298509.c2183423077@nixpkgs.nixlore.dev>
In-Reply-To: <298509@nixpkgs.nixlore.dev>
References: <298509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298509#issuecomment-2183423077
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no such thing as "`caddy-latest`" in nixpkgs.
There was never and likely never will be.

It must come from your configuration or some input of that.

Edit: It's your own package @jordan-bravo. You will have to set `meta.mainPackage` yourself if you want the warning to go away: https://github.com/jordan-bravo/.nix/blob/cf93ce7978f4a002caf1adb78228310043e18a1f/nixos/shared/caddy.nix#L6
