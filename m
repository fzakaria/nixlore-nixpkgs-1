From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: intel-undervolt
Date: Sun, 07 Apr 2024 00:49:11 +0000
Message-ID: <301938.c2041255956@nixpkgs.nixlore.dev>
In-Reply-To: <301938@nixpkgs.nixlore.dev>
References: <301938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301938#issuecomment-2041255956
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can only package whichever you find useful.

I normally package what people ask since I don't need any package that is not already packaged.

> $out/share
Is used for stuff that is used outside of the package.

The thing is I am pretty sure the /etc path is hard coded at config.c, perhaps I should apply a patch?
