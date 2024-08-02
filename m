From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgit2: 1.7.2 -> 1.8.1; python312Packages.pygit2: 1.14.1 -> 1.15.0
Date: Fri, 02 Aug 2024 07:42:51 +0000
Message-ID: <317275.c2264773681@nixpkgs.nixlore.dev>
In-Reply-To: <317275@nixpkgs.nixlore.dev>
References: <317275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317275#issuecomment-2264773681
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching.
And yikes, how would we even override that? it's coming in via `buildInputs = [ (callPackage ./romkatv_libgit2.nix { }) ];` which in turn has a `libgit2` input...
