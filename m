From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobuoy: 0.56.14 -> 0.57.1
Date: Sat, 09 Dec 2023 21:02:12 +0000
Message-ID: <272983.c1848682024@nixpkgs.nixlore.dev>
In-Reply-To: <272983@nixpkgs.nixlore.dev>
References: <272983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272983#issuecomment-1848682024
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not sure this is worth writing a custom update script.
> 
> yeah i think this might be worth updating upstream to read `vcs.revision` from `BuildInfo` instead of stamping with flags.

Not sure I agree with this. From a reproducible builds point of view, version control information just don't belong into binaries.
