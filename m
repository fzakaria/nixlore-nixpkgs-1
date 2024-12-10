From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: improve EOL evaluation errors
Date: Tue, 10 Dec 2024 14:19:05 +0000
Message-ID: <363439.c2531766432@nixpkgs.nixlore.dev>
In-Reply-To: <363439@nixpkgs.nixlore.dev>
References: <363439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363439#issuecomment-2531766432
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So how about we keep: 
> 
> - maintainers
> - platforms
> - description (with suffix?)
> - homepage

Sounds good to me!

> >  The license field is also missing which prevents Hydra from caching the build results so it's important to have.
> 
> I'm not sure that's the case.  Things that live in nixpkgs (e.g. `stdenv`, `nuget-to-nix`) seem to omit license and are still cached.

But won't that affect the display in `search.nixos.org` as well?
It's important to not omit information from the end user of the package being wrapped. Ideally the wrapper should be totally invisible to the end user.
