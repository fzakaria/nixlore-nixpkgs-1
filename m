From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/obs-studio: init
Date: Mon, 29 Jan 2024 13:44:36 +0000
Message-ID: <282903.c1914724739@nixpkgs.nixlore.dev>
In-Reply-To: <282903@nixpkgs.nixlore.dev>
References: <282903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282903#issuecomment-1914724739
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where would that be? `wrapOBS` is not even available on https://search.nixos.org/packages. And if it were, the parameters wouldn't be discoverable. IMHO `wrapOBS` is not easily discoverable since its name doesn't start with `obs` but that is a separate issue.
> 
> Since the standard NixOS way for configuring wrappers is a NixOS module which is also done for other programs, I don't see any reason not to add this module.

I agree. This is why I drafted this implementation.



> The test in its current form is kind of useless, though. I would prefer to remove it and or add something useful like loading a module and starting a stream.

Indeed ! Could you link me to some resource on how to implement such a test ? I was not able to find examples in the repo...
