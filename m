From: "aloop" <aloop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.network: ipv6 type, mkNetworkingOption and lib documentation
Date: Sat, 13 Jul 2024 11:06:34 +0000
Message-ID: <326765.c2226857465@nixpkgs.nixlore.dev>
In-Reply-To: <326765@nixpkgs.nixlore.dev>
References: <326765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326765#issuecomment-2226857465
X-GitHub-Login: aloop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder about the ergonomics of this from a user perspective? Conforming to this type may be a little unintuitive, I think most users would expect a module option with an ip address type to take a string and verify that it’s a valid IP address, but if I’m reading the code correctly this requires parsing the string with fromString (which the user would have to know exists) first? Am I misunderstanding the intended use-case?
