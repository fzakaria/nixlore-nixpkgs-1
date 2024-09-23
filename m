From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplib: 0.17.3 -> 0.18.0
Date: Mon, 23 Sep 2024 06:26:22 +0000
Message-ID: <343819.c2367324275@nixpkgs.nixlore.dev>
In-Reply-To: <343819@nixpkgs.nixlore.dev>
References: <343819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343819#issuecomment-2367324275
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream release notes mention a breaking change this time around.
> Breaking change: Made default server and client read/write timeout settings separately

I no longer maintain any packages that use this library.

Pinging maintainers of dependants to test that this update does not cause any issues.
- `lime3ds`: @arthsmn 
- `zeal`: @peterhoeg @AndersonTorres 
- `obs-studio-plugins.advanced-scene-switcher`
  No maintainers listed, so pinging `obs-studio` maintainers: @jb55 @materusPL @fpletz

Now might also be a good time for someone who actually maintains a package that uses `httplib` take over as maintainer.
