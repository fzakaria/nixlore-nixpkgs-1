From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 87.0 -> 91.0
Date: Thu, 03 Apr 2025 09:09:11 +0000
Message-ID: <395529.c2774991680@nixpkgs.nixlore.dev>
In-Reply-To: <395529@nixpkgs.nixlore.dev>
References: <395529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395529#issuecomment-2774991680
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>   src = fetchFromGitea {
>     domain = "codeberg.org";
>     owner = "mbunkus";
>     repo = "mkvtoolnix";
>     tag = "release-${finalAttrs.version}";
>     hash = "";
>   };
> ```
> 
> would be more appropriate
> 
> and you could change rec to finalAttrs too, while at it

sure, just gimme a min
