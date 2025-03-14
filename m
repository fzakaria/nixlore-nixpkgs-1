From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npins: 0.2.4 -> 0.3.0
Date: Fri, 14 Mar 2025 22:34:09 +0000
Message-ID: <389960.c2725912967@nixpkgs.nixlore.dev>
In-Reply-To: <389960@nixpkgs.nixlore.dev>
References: <389960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389960#issuecomment-2725912967
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still am convinced that putting hashes out of the code into a machine readable format is superior to having to mokey-patch Nix expressions with find and replace or static analysis, but as this PR clearly shows most applications have more hashes to pin than just the sources which kind of defeats the point. Attempts to fix this were not fruitful, so I eventually abandoned that idea
