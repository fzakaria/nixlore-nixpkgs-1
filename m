From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh got broken by Nix 2.25 or 2.26
Date: Tue, 22 Apr 2025 23:12:26 +0000
Message-ID: <400784.c2822674647@nixpkgs.nixlore.dev>
In-Reply-To: <400784@nixpkgs.nixlore.dev>
References: <400784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400784#issuecomment-2822674647
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested 6361667c9166dfa7379f797b2201a547a3336568, my Nix daemon is 2.3.18, so could be that something in the daemon protocol goes wrong (as I understand it, it's not exactly stable, but I haven't had any issues with these scripts up until now).
