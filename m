From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beeper: 3.109.1 -> 3.110.1
Date: Thu, 05 Dec 2024 23:54:59 +0000
Message-ID: <361944.c2521749969@nixpkgs.nixlore.dev>
In-Reply-To: <361944@nixpkgs.nixlore.dev>
References: <361944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361944#issuecomment-2521749969
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jiriks74,

Thank you for your contribution! We actually have an update script that handles this process for us via @r-ryantm, but I still appreciate the effort you've put in. I could be wrong but it seems r-ryantm is taking a bit longer than usual to catch updates but I haven't looked into that myself.

At this time, we'd prefer to keep the source pointed at Beeper directly. This avoids unnecessary traffic to archive.org and mitigates potential instability issues with their service. However, if you'd like to try using our update script to make the changes, you can revert your edits in your working branch and run the following:

```nix-shell maintainers/scripts/update.nix --argstr package beeper```

This will execute the update script we have for this derivation: https://github.com/NixOS/nixpkgs/blob/21de726c192ca9e7cc02a376dda62070272e1046/pkgs/by-name/be/beeper/package.nix#L54-L64

And generate the necessary updates in your working branch. Once you've evaluated the changes and pushed them, I'd be happy to review and approve them if everything looks good.

Thanks again for contributing, and let me know if you have any questions!
