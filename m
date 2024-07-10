From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.netbox-documents: init at 0.7.0; python311Packages.drf-extra-fields: init at 3.7.0
Date: Wed, 10 Jul 2024 21:41:16 +0000
Message-ID: <312866.c2221569621@nixpkgs.nixlore.dev>
In-Reply-To: <312866@nixpkgs.nixlore.dev>
References: <312866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312866#issuecomment-2221569621
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~Note: this plugin doesn't have a version compatible with NetBox 4.0.0+ yet, so this plugin might get marked as broken as soon as we upgrade NetBox in nixpkgs~
> 
> A 4.0-only version was released: https://github.com/jasonyates/netbox-documents/releases/tag/v0.7.0

How should we handle this (different plugin versions required for different versions of netbox)?
I kinda have the same problem with https://github.com/NixOS/nixpkgs/pull/312861

The `pythonImportsCheck` you mentioned above, seams to be working as expected.

@SuperSandro2000 rebase is done
