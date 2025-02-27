From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.systemdunitparser: init at 0.3
Date: Thu, 27 Feb 2025 15:31:01 +0000
Message-ID: <385337.c2688311052@nixpkgs.nixlore.dev>
In-Reply-To: <385337@nixpkgs.nixlore.dev>
References: <385337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385337#issuecomment-2688311052
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Done
> 
> You need to also add it to `pkgs/top-level/python-packages.nix`
> 
> > But I do not know how to build it now
> 
> Try the `pkgs.python3Packages.systemdunitparser` attribute

Thank you very much

You think `nix-update-script` should work like this?
