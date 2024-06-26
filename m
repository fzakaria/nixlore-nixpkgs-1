From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing package license on unstable: cudaPackages.* are now unfree
Date: Wed, 26 Jun 2024 00:03:24 +0000
Message-ID: <312766.c2190231303@nixpkgs.nixlore.dev>
In-Reply-To: <312766@nixpkgs.nixlore.dev>
References: <312766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312766#issuecomment-2190231303
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `license.shortName`, cf. the snippet: https://gist.github.com/SomeoneSerge/d572b9f9862ba4f6b277a6d10ad13dd0#file-config-nix-L9-L19. There isn't, that I know of, a strict convention as to which parts of an `license` attrset to consider uniquely identifying... Wdyt?

Browsing through the code again, we're setting the license somewhere late in the scope composition using overrideAttrs, this looks very confusing and very ugly, we should change that...
