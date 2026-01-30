From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archi: build from source
Date: Fri, 30 Jan 2026 13:12:41 +0000
Message-ID: <360270.c3823682521@nixpkgs.nixlore.dev>
In-Reply-To: <360270@nixpkgs.nixlore.dev>
References: <360270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360270#issuecomment-3823682521
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303 @paumr

I have read https://github.com/archimatetool/archi/issues/1202 too

I think [Phillipus](https://github.com/Phillipus) has been deeply annoyed by other third party packagers in the past, notably by issues raised to him due to bad packaging, wasting his time

Also they does not seem to be against third party packaging, but against any of his time being wasted by them when it is not of his responsibility.
Since nixpkgs users are usually way more astute about how software, Linux, and packaging works in average compared to other distributions, we might add a "Report any packaging issue to NixOS/nixpkgs instead of upstream archimatetool/archi"

Also from him:

>> So it makes sense that some relatively stable/predictable URL scheme for fetching the package would be highly appreciated.
> 
> I will do that if it's possible. But note this - sometimes the download links will change. Recently my ISP was getting hammered leading to error 500 for extended periods. I had to change the link URLs.

So technically, building from source would be preferable (well, it is the case even without the URL occasional change problem, but it is even more so then)

Also @paumr :

> This was initially not merged, since it sadly was not reproducible (means the hash changed with each build).

Do you have clues about why it was not reproducible?
Is it unfixable?
