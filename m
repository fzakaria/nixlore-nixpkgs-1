From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Thu, 03 Oct 2024 22:18:00 +0000
Message-ID: <337345.c2392435501@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2392435501
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see the benefits for some users to choose to use alsa-lib directly, rather than via Pipewire/Pulseaudio.

That said, are we confident we understand what such users will want from this sort of module?

Even if a user is interested in such a setup, will those understand what this module offers (in terms of functionality/compatibility) and how to use it? If I wanted a similar module, I don't think I'd be confident that it'd continue to work in ways I expect (relationship between objects, behaviour of things like `ALSA_AUDIO_IN`), and I'm not sure nixpkgs is the best place to define/maintain those sorts of semantics. Are we willing to take on the maintenance burden that comes from offering this API?

Minimal-but-useful-to-many can be tricky to achieve, and I wonder whether figuring out that balance is best done outside of nixpkgs for the moment?
