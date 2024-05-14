From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedtest-go: 1.70 -> 1.7.5
Date: Tue, 14 May 2024 06:36:06 +0000
Message-ID: <311444.rc1599455288@nixpkgs.nixlore.dev>
In-Reply-To: <311444.rc1599346579@nixpkgs.nixlore.dev>
References: <311444@nixpkgs.nixlore.dev> <311444.rc1599346579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311444#discussion_r1599455288
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/speedtest-go/default.nix b/pkgs/tools/networking/speedtest-go/default.nix
> @@ -1,22 +1,22 @@
> [...]
>      owner = "showwin";
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-G/ovJk/4pDSDlOUSP9/d0vzTg5IaMPMMPhAN+VGxi/c=";
> +    hash = "sha256-8YN7k7sP0S3MIArUfwDYMQvcCKNTxauQjevyOoisAuc=";
>    };
>  
>    vendorHash = "sha256-wQqAX7YuxxTiMWmV9LRoXunGMMzs12UyHbf4VvbQF1E=";

Checking the repository the owner didn't update for about a year.

To double check a possibile change i updated the vendorHash value using the `lib.fakeHash` to see what was the real value.

It builds fine
