From: "universish" <universish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I cannot run auth.appimage in NixOS. error while loading shared libraries: libepoxy.so.0
Date: Thu, 24 Oct 2024 12:45:56 +0000
Message-ID: <350383.c2435199343@nixpkgs.nixlore.dev>
In-Reply-To: <350383@nixpkgs.nixlore.dev>
References: <350383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350383#issuecomment-2435199343
X-GitHub-Login: universish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also read the manual and the wiki page in detail, so I reorganized the code as in the wiki page:

>   programs.appimage = {
>     enable = true;
>     binfmt = true;
>     package = pkgs.appimage-run.override {
>       extraPkgs = pkgs: [ pkgs.libepoxy ];
>     };
>   };
