From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages/aliases: init
Date: Wed, 20 Mar 2024 20:37:12 +0000
Message-ID: <297218.c2010578936@nixpkgs.nixlore.dev>
In-Reply-To: <297218@nixpkgs.nixlore.dev>
References: <297218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297218#issuecomment-2010578936
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> autoAddOpenGLRunpathHook = lib.trivial.warn ...

I'm pretty sure Ofborg won't let this through

> So, just to confirm, we'll be removing aliases.nix once this migration is complete?

I think it makes sense for nested package sets to follow the practices of the top-level `pkgs`. If that brings too much complexity it's maybe something to address at a more global scale.
