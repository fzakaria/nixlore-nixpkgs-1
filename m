From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.9 cannot be installed system wide
Date: Thu, 09 May 2024 11:43:07 +0000
Message-ID: <310302.c2102504075@nixpkgs.nixlore.dev>
In-Reply-To: <310302@nixpkgs.nixlore.dev>
References: <310302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310302#issuecomment-2102504075
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> python doesn't go in systemPackages anyway, this is why we have mkShell and/or actual python builders in the first place

that seems a bit extreme. I use python as a calculator, and I want it on path.

> python39.doc builds just fine on master

can we get a backport of the fix then?
