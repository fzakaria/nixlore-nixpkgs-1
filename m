From: "r33drichards" <r33drichards@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add flags to tailscaled
Date: Fri, 16 Feb 2024 21:41:16 +0000
Message-ID: <289386.c1949373579@nixpkgs.nixlore.dev>
In-Reply-To: <289386@nixpkgs.nixlore.dev>
References: <289386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289386#issuecomment-1949373579
X-GitHub-Login: r33drichards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seeing as this deprecates an option i'm not sure if this would be the correct approach or if i should gracefully deprecate interfaceOptions, but I'm not sure if its worth handling that case or not. Would prefer not to break backwards compatibility and i don't know how tailscaled would accept multiple definitions of `--tun`
