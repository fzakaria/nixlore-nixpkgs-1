From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghostty: Error When Installing Through nix-env
Date: Fri, 11 Apr 2025 15:23:11 +0000
Message-ID: <397822.c2797222338@nixpkgs.nixlore.dev>
In-Reply-To: <397822@nixpkgs.nixlore.dev>
References: <397822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397822#issuecomment-2797222338
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NB as mentioned, `nix profile install 'nixpkgs#ghostty^out'` may work as a workaround, as the conflict comes from the `terminfo` output.
