From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: services.netbox.plugins
Date: Thu, 09 May 2024 07:36:44 +0000
Message-ID: <261522.c2102122201@nixpkgs.nixlore.dev>
In-Reply-To: <261522@nixpkgs.nixlore.dev>
References: <261522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261522#issuecomment-2102122201
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's currently two PRs in progress:

- https://github.com/NixOS/nixpkgs/pull/301273
- https://github.com/NixOS/nixpkgs/pull/307786

Plugins seems to be quite similar, packaging wise. I have a bunch of them currently on my working tree, but I'm discussing with my colleagues to see which one we want, so which one I'd be willing to maintain. But so far, packaging each NetBox plugin has been pretty much copying pasting.

Another I think I'll propose, is to rename `services.netbox.plugins` -> `services.netbox.extraPackages`, so that it's clearer on what it does. It may be more obvious that `settings.PLUGINS` needs to be set.
