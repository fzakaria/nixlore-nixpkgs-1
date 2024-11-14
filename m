From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] choose-gui: fix build
Date: Thu, 14 Nov 2024 04:15:11 +0000
Message-ID: <355550.c2475378701@nixpkgs.nixlore.dev>
In-Reply-To: <355550@nixpkgs.nixlore.dev>
References: <355550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355550#issuecomment-2475378701
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn’t build for me on `x86_64-darwin`. WIll try to take a look tomorrow, but maybe try adding `buildInputs = [ apple-sdk_11 ];`, as it seems we may need a newer SDK after all :)
