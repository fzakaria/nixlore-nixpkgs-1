From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Sun, 08 Sep 2024 18:16:59 +0000
Message-ID: <327982.c2336777155@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2336777155
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MaxistheSpy glad you find it useful. Please note that as other comments have said my flake isn't ideal as it doesn't build the app from source, it merely extracts the release provided by the Zen Browser project.

However, I'm not extremely concerned in that regard -- I'd rather Nix do the fetching and extracting of the archive until the process of building from source with Nix is more ironed out 😄
