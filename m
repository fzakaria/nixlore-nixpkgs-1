From: "2403772980ygy" <2403772980ygy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvdb (dependency of bambu-studio, incompatible boost versions)
Date: Wed, 06 Nov 2024 02:57:16 +0000
Message-ID: <353863.c2458629453@nixpkgs.nixlore.dev>
In-Reply-To: <353863@nixpkgs.nixlore.dev>
References: <353863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353863#issuecomment-2458629453
X-GitHub-Login: 2403772980ygy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same issue here.
> 
> I have just updated my flake which uses the nixpkgs master branch:
> 
> ```
> • Updated input 'nixpkgs':
>     'github:nixos/nixpkgs/169f5639532ae118919a2a384eef2661e1cf6228?narHash=sha256-YQ06F86gDzDlLU3xVbM49HNhqPV24TVGeGopemKDAmI%3D' (2024-11-05)
>   → 'github:nixos/nixpkgs/71f04a2e549681c3690951418af046414a715b46?narHash=sha256-CFSH2IdTKbH6KR3cT4NmJABxqFkUFQ3Dmn3LopHjWWE%3D' (2024-11-06)
> ```
> 
> The commit [71f04a2](https://github.com/NixOS/nixpkgs/commit/71f04a2e549681c3690951418af046414a715b46) dates back to less than an hour ago...

Despite the commit being dated back to (two hours, I guess), the last update for openvdb happened to be about 4 days ago. I don't think that package was broken for so long and remain unnoticed.

Nix does provide boost up to version 1.85, and I don't quite know which version matches boost.
