From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpdf: 4.04 -> 4.05
Date: Wed, 14 Feb 2024 20:05:06 +0000
Message-ID: <288080.c1944508035@nixpkgs.nixlore.dev>
In-Reply-To: <288080@nixpkgs.nixlore.dev>
References: <288080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288080#issuecomment-1944508035
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know this is marked insecure, but do we want to support old versions? Currently when a new version comes out the old version's url gets changed (an "/old " is added) so it no longer builds. A fix to this e.g. would be to change the source url to:
> 
> ```
>     urls = [ 
>       "https://dl.xpdfreader.com/xpdf-${version}.tar.gz"
>       "https://dl.xpdfreader.com/old/xpdf-${version}.tar.gz"
>     ];
> ```

Done, thanks.
