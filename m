From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deluge fails to start with python error "pyasn1 0.6.0 ... requirement 'pyasn1<0.6.0,>=0.4.6'"
Date: Sat, 18 May 2024 18:44:25 +0000
Message-ID: <312717.c2118948342@nixpkgs.nixlore.dev>
In-Reply-To: <312717@nixpkgs.nixlore.dev>
References: <312717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312717#issuecomment-2118948342
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error was surely not introduced by this commit in particular.  I'd guess some a bit earlier commit (probably f9e5f5d9d6e0), but I don't expect it makes that much difference.
