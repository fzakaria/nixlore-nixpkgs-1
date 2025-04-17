From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Thu, 17 Apr 2025 04:08:03 +0000
Message-ID: <398813.c2811682477@nixpkgs.nixlore.dev>
In-Reply-To: <398813@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#issuecomment-2811682477
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Move this package to by-name.
> 
> I'm not sure, because the old version of geph was also placed in this directory. [pkgs/applications/networking/geph/default.nix](https://github.com/NixOS/nixpkgs/blob/c02cda63633f02749b3bc95992be02289e03b0b0/pkgs/applications/networking/geph/default.nix)

almost all packages should be in by-name, including this one
