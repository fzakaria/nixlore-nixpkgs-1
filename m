From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vpn-slice: add iproute2,iptables to propagatedBuildInputs
Date: Tue, 17 Oct 2023 16:50:10 +0000
Message-ID: <261216.c1766804799@nixpkgs.nixlore.dev>
In-Reply-To: <261216@nixpkgs.nixlore.dev>
References: <261216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261216#issuecomment-1766804799
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making me double check this - it appears to indeed be some magic specific to the Python wrapper in nixpkgs. I wasn't aware of this, since it's unlike the rest of nixpkgs.

I feel like `substituteInPlace` would be more idiomatic here and perhaps more future proof, but I don't care to the extent of blocking this, will let you decide :)
