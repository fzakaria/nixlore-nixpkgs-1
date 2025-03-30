From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: Browser support broken
Date: Sun, 30 Mar 2025 04:50:28 +0000
Message-ID: <393177.c2764383970@nixpkgs.nixlore.dev>
In-Reply-To: <393177@nixpkgs.nixlore.dev>
References: <393177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393177#issuecomment-2764383970
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is your browser installed through the Programs.browsername.enable=true; method?

The issue isn't related about `browser`. It's related to `browserSupport` in OBS package.

> OBS: 30.2.3

This obs version is really old:

```nu
●   obs -V
OBS Studio - 31.0.2
```

> you can take your configuration back to this version

and this isn't a real solution. The solution could be update CEF to the last version compatible with obs-studio
