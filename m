From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.jaxlibWithCuda`
Date: Mon, 18 Mar 2024 02:21:58 +0000
Message-ID: <296737.c2002759656@nixpkgs.nixlore.dev>
In-Reply-To: <296737@nixpkgs.nixlore.dev>
References: <296737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296737#issuecomment-2002759656
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I was wondering about the same thing because I knew you updated that hash not long ago.

Does that hash depend on any online resources that may change or on other packages? If not, then this package may have some obscure reproducibility issues.

This package is so complex that I cannot see what it is doing there at glances.
