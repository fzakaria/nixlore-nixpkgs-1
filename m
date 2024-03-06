From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Wed, 06 Mar 2024 18:03:58 +0000
Message-ID: <290808.c1981489580@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1981489580
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried a couple of things like:

```
      export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${darwin.apple_sdk.frameworks.Kernel}/Library/Frameworks/Kernel.framework/Versions/A/Headers"
```

But I always end up without ptrauth.h or the stdlib.
Hey @tjni @toonn, saw you have recently worked on somewhat similar issues. Can you help? 😃
