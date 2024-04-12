From: "ashuramaruzxc" <ashuramaruzxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mullvad VPN 2024.1 unstable is broken
Date: Fri, 12 Apr 2024 12:24:50 +0000
Message-ID: <303582.c2051662336@nixpkgs.nixlore.dev>
In-Reply-To: <303582@nixpkgs.nixlore.dev>
References: <303582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303582#issuecomment-2051662336
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@relaxshon
> Use the kernel hardened

Does this issue only appears on a hardened kernel? if so have you tried downgrading or upgrading the hardened kernel?
Would like to get an output of `nix-shell -p nix-info --run "nix-info -m` to replicate it on my side
