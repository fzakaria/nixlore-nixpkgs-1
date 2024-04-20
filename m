From: "colinrozzi" <colinrozzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trace: warning while doing nix-env -u
Date: Sat, 20 Apr 2024 13:20:15 +0000
Message-ID: <306276.c2072225882@nixpkgs.nixlore.dev>
In-Reply-To: <306276@nixpkgs.nixlore.dev>
References: <306276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306276#issuecomment-2072225882
X-GitHub-Login: colinrozzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the same error on Debian GNU/Linux 11 (bullseye).

I have a fresh install of both debian and nix, and whenever   I run ``` nix-env -i ``` with any package, I get the first 9 lines of the above error, every one starting with cudaPackages.
