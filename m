From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] widevine-cdm: add aarch64 support
Date: Thu, 13 Feb 2025 09:56:12 +0000
Message-ID: <343393.c2656073612@nixpkgs.nixlore.dev>
In-Reply-To: <343393@nixpkgs.nixlore.dev>
References: <343393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343393#issuecomment-2656073612
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sanderhollaar Netflix also needs a chromeOS useragent to work (Netflix, wtf??)

(taken from the blog article by the guy that wrote the implementation https://www.da.vidbuchanan.co.uk/blog/netflix-on-asahi.html#netflixspecific-annoyances)

`Mozilla/5.0 (X11; CrOS aarch64 15236.80.0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/109.0.5414.125 Safari/537.36` is what I use on firefox on my m2 to watch Netflix, I haven't tested it on ungoogled-chromium but I guess it should work as well,

in case you didn't know yet, maybe try that

Spotify should work out-of-the box so it might be good to test that first/if other drm content works
