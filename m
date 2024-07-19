From: "JaviMerino" <JaviMerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.copilot: fix dependencies
Date: Fri, 19 Jul 2024 11:18:39 +0000
Message-ID: <328400.c2238930154@nixpkgs.nixlore.dev>
In-Reply-To: <328400@nixpkgs.nixlore.dev>
References: <328400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328400#issuecomment-2238930154
X-GitHub-Login: JaviMerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see.  Another thing that works is:

``` nix
propagatedUserEnvPkgs = packageRequires ++ [ nodejs ];
```

Is this preferred?
