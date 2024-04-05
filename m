From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnetCorePackages.dotnet_9.vmr: 9.0.0-preview.1 -> 9.0.0-preview.2
Date: Fri, 05 Apr 2024 17:38:10 +0000
Message-ID: <301546.c2040316903@nixpkgs.nixlore.dev>
In-Reply-To: <301546@nixpkgs.nixlore.dev>
References: <301546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301546#issuecomment-2040316903
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Given the amount of patches we're having to do and how version-dependent they are, I'm starting to think that we'd be better off maintaining a fork of the VMR
> 
> A lot of these are issues that are tracked upstream, or nixisms.  I'm not sure I'm ready to maintain a fork.
> 
> Hopefully things will get more stable after the preview releases are done.

I mean, what I had in mind was just forking the VMR, applying these changes onto the release branch and then periodically rebasing it with new releases, but maybe I've underestimated the effort
