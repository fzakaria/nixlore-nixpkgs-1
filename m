From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsConf: add impureFontDirectories argument
Date: Wed, 03 Jan 2024 14:17:02 +0000
Message-ID: <270245.c1875441154@nixpkgs.nixlore.dev>
In-Reply-To: <270245@nixpkgs.nixlore.dev>
References: <270245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270245#issuecomment-1875441154
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, interesting. Are you positive that this PR is the cause (I am going to assume yes – just double checking)?

Not sure. I tried to build python3Packages.afdko on this branch directly but the build would fail for some other reasons. As a result I am not sure how we can confirm without merging this in staging. It seems to be used by nototools mostly so not that impactful if the package breaks (worst case, users can skip the checks). 
The only thing I can think of would be to let this have its own test but I wonder if that's worth it ? I guess it depends on how comfortable you are with this PR. Let me know if you wanna add a test else  I think it can be merged as is.
