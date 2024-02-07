From: "singatias" <singatias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-awesome: 6.4.2 -> 6.5.2
Date: Wed, 07 Feb 2024 21:22:53 +0000
Message-ID: <285394.c1932957054@nixpkgs.nixlore.dev>
In-Reply-To: <285394@nixpkgs.nixlore.dev>
References: <285394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285394#issuecomment-1932957054
X-GitHub-Login: singatias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hi @afresquet, I was about to do the same thing but I didn't figure out where is the sha256sum is coming from, I downloaded the official package from font-awesome website for the desktop .zip and I was wondering what to do in case I want to help maintainers updating packages when needed.
> > Thank you :)
> 
> Hello, I used [nurl](https://github.com/nix-community/nurl), the command and output look like this:
> 
> ```shell
> $ nix run nixpkgs#nurl -- https://github.com/FortAwesome/Font-Awesome/ 6.5.1
> fetchFromGitHub {
>   owner = "FortAwesome";
>   repo = "Font-Awesome";
>   rev = "6.5.1";
>   hash = "sha256-fwMr7af/YUmkb83JFo+KlDQCYXazAYxlbKWVyej2phg=";
> }
> ```
> 
> btw, if you react with 👍 instead of 🎉 it will show up higher in priority since they filter by that emoji 😃

Awesome thank you :D
