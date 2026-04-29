From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Wed, 29 Apr 2026 12:55:55 +0000
Message-ID: <363992.c4343846348@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-4343846348
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May be a dumb question, but why not just download the tar from the latest release and call it a day? Why the need to build from source?
> 
> Because from a quick scan: 1, you are missing some PGO intrumentation and 2, you are just packaging en_US language packs

As apart of our [quick starting to packaging](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package) it states that we have to build from source where possible and this also applies specially to security critical packages:
> Security-critical components that are part of larger packages should be unvendored (=use the nixpkgs package as dependency, instead of vendored and pinned sources).
> ...
> Source-available software should be built from source where possible. Binary blobs risk supply chain attacks and vendored outdated libraries.
