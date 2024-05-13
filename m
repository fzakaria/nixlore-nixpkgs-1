From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vmagent: build from victoriametrics derivation
Date: Mon, 13 May 2024 11:06:19 +0000
Message-ID: <308271.c2107285404@nixpkgs.nixlore.dev>
In-Reply-To: <308271@nixpkgs.nixlore.dev>
References: <308271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308271#issuecomment-2107285404
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could be excluded.
But it was compiled on the old derivation as well
https://github.com/NixOS/nixpkgs/blob/a19df53e4ab6fe370bcc77d27bae3be432371547/pkgs/by-name/vi/victoriametrics/package.nix#L22
 and excluding it now would be a breaking change then.

Also it might be reasonable to also have a vmagent sitting around, when some want to also push metrics of the server where VictoriaMetrics is running.
So it's up on reviewers if we should exclude it and make it a breaking change.

If so I will draft and wait until post 24.05 as breaking changes are currently disallowed.
