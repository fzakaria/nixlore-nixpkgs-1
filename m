From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `beamPackages.rebar3Relx` appears to be broken
Date: Mon, 16 Oct 2023 21:26:00 +0000
Message-ID: <261354.c1765303267@nixpkgs.nixlore.dev>
In-Reply-To: <261354@nixpkgs.nixlore.dev>
References: <261354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261354#issuecomment-1765303267
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC escript will need erts to run right ? 

It seems that we should just add a conditional on the postinstall script if the release type is release.
