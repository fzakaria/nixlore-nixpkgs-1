From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: nixVersions.unstable has been removed. For bleeding edge (Nix master, roughly weekly updated) use nixVersions.git, otherwise use nixVersions.latest.
Date: Fri, 10 May 2024 15:25:23 +0000
Message-ID: <310615.c2104803413@nixpkgs.nixlore.dev>
In-Reply-To: <310615@nixpkgs.nixlore.dev>
References: <310615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310615#issuecomment-2104803413
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error tells you exactly what you need to change - either use nixVersions.git or nixVersions.latest if you still want the unstable versions.
