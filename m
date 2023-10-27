From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/woodpecker-server: change type of environmentFile to list of paths
Date: Fri, 27 Oct 2023 13:50:33 +0000
Message-ID: <262781.c1782955143@nixpkgs.nixlore.dev>
In-Reply-To: <262781@nixpkgs.nixlore.dev>
References: <262781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262781#issuecomment-1782955143
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we could migrate users away from a single string through `coercedTo str (f: [ f ]) list` (+ a warning if the option isn't of `list` type): this would preserve backwards compatibility.
