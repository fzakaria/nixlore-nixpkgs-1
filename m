From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 10:44:31 +0000
Message-ID: <318647.c2180370588@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2180370588
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > -p:Version=${APP_VERSION} probably isn't necessary, I'd guess.
> 
> You do want to set the version somewhere. I don't know if you magic nix script already does that, but the version should be passed into the build.

Oh, maybe that's causing the NETSDK1134 error? Update: Added, but nope, that's not it.

`--use-current-runtime` also doesn't help with that error.
