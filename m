From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] yt-dlp: 2023.10.13 -> 2023.11.14
Date: Mon, 11 Dec 2023 07:28:24 +0000
Message-ID: <267565.c1849466380@nixpkgs.nixlore.dev>
In-Reply-To: <267565@nixpkgs.nixlore.dev>
References: <267565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267565#issuecomment-1849466380
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails because of
>
> ```
>        > ERROR: No matching distribution found for requests<3,>=2.31.0
> ```
I guess we can and should update. requests 2.29 has a security issue itself and 2.31 fixes it. 2.30 introduces an optional dependency with urllib3 2.0.

I wonder whether this would cause a large rebuild, but then again, it's a security update in itself.
