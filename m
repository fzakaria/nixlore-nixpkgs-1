From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lilv`: `lilvmm.hpp` not including `lilv.h`
Date: Fri, 15 Nov 2024 02:35:09 +0000
Message-ID: <356061.c2477835140@nixpkgs.nixlore.dev>
In-Reply-To: <356061@nixpkgs.nixlore.dev>
References: <356061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356061#issuecomment-2477835140
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m afraid I have no knowledge of this package whatsoever. Maybe look at the history [before it was moved](https://github.com/NixOS/nixpkgs/commits/571c71e6f73af34a229414f51585738894211408/pkgs/development/libraries/audio/lilv/default.nix?browsing_rename_history=true&new_path=pkgs/by-name/li/lilv/package.nix&original_branch=master), although that seems to show the classic story of a package being added, abandoned, and then kept going indefinitely by treewide contributors who have probably never used it.

Does it come with a `.pc` file that specifies the appropriate include directory flags to use?
