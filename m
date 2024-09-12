From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UKI direct boot
Date: Thu, 12 Sep 2024 11:55:36 +0000
Message-ID: <341357.c2346086483@nixpkgs.nixlore.dev>
In-Reply-To: <341357@nixpkgs.nixlore.dev>
References: <341357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341357#issuecomment-2346086483
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could just use an [activation script](https://search.nixos.org/options?channel=unstable&show=system.userActivationScripts&from=0&size=50&sort=relevance&type=packages&query=activationScript) to add the boot entry via EFI variables if I get your question right here. 

I don't think this is something that upstream-NixOS should support, as most users will just have a boot menu. But feel free to open a PR adding such a hook if you think that this is useful.
