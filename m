From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma6 lock-screen: virtual keyboard not working
Date: Thu, 05 Mar 2026 08:55:47 +0000
Message-ID: <303526.c4003418878@nixpkgs.nixlore.dev>
In-Reply-To: <303526@nixpkgs.nixlore.dev>
References: <303526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303526#issuecomment-4003418878
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean plasma-login-manager via `services.displayManager.plasma-login-manager.enable = true;` as in https://github.com/pbek/nixcfg/blob/1c75e7d6352fa6b067439eb2b5a55dd2699d6d29/modules/hokage/plasma.nix#L32-L33. Sorry, I should have mentioned that.
