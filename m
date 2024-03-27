From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcdr: 2.2.0 -> 2.2.1
Date: Wed, 27 Mar 2024 12:23:56 +0000
Message-ID: <299201.c2022638899@nixpkgs.nixlore.dev>
In-Reply-To: <299201@nixpkgs.nixlore.dev>
References: <299201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299201#issuecomment-2022638899
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something doesn't add up here. When I run nixpkgs-review I get:

```
error: hash mismatch in fixed-output derivation '/nix/store/iinc7ybshd79j10p42iwbbqnjnj0w37g-source.drv':
         specified: sha256-A0tBlbTWcFHuaFWlU9Co1z8oiQBwWjH5/ONaxwfa3CA=
            got:    sha256-9eIPGGrDBsxLbX+oR++jg8ddUYKOC3nLnqg0q1bxPZU=
```

The [activity log](https://github.com/eProsima/Fast-CDR/activity?time_period=week) indicates that the original v2.2.1 tag was deleted and a new one was force-pushed (I have a screenshot, but cannot upload it). Our bot probably uses the older tag's sources.
