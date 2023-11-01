From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] mercury-browser-bin: init at 122.0.2
Date: Wed, 01 Nov 2023 23:34:35 +0000
Message-ID: <261805.c1789833570@nixpkgs.nixlore.dev>
In-Reply-To: <261805@nixpkgs.nixlore.dev>
References: <261805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261805#issuecomment-1789833570
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think ideally this would build the project, and not simply download the binary. Perhaps changing it to mercury-browser-bin would be more appropriate if this is "simply" a redistribution of their prebuilt binaries.
> 
> I have tested it though, and it does appear to work correctly. Not much as been tested from my side of things though, just a quick bit of browsing and video playback. Browsers are complicated beasts to test.

I initially wanted to build from source, but that seems like quite the process, with all the patches, and I decided to go with just the binary for now. I can rename this to `mercury-browser-bin` though, that makes sense.

At some later time I can probably look at making a new package that builds it from source.
