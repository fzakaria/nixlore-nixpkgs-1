From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kodiPackages.sling
Date: Wed, 06 Dec 2023 16:26:11 +0000
Message-ID: <272503.c1843239648@nixpkgs.nixlore.dev>
In-Reply-To: <272503@nixpkgs.nixlore.dev>
References: <272503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272503#issuecomment-1843239648
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to do this myself, but I don't know how to get oauthlib into the main kodi derivation so I can then use it in propagatedBuildInputs. Probably just `kodi.buildInputs ++ [ pythonPackages.oauthlib ];`, but waiting on nixpkgs to finish cloning to test.
