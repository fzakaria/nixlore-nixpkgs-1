From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_12.digimend
Date: Sun, 29 Dec 2024 23:03:45 +0000
Message-ID: <363873.c2564860820@nixpkgs.nixlore.dev>
In-Reply-To: <363873@nixpkgs.nixlore.dev>
References: <363873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363873#issuecomment-2564860820
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this exact problem, and it seems like the fix (for now) is just a one line patch addding/removing one const (which is kind of cosmetic in c/++ anyway...) or disabling warnings=errors in the CFLAGs. Wonder if the current maintainer would look into this?
