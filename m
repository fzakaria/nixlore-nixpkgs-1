From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu24: 24.0.0 -> 24.0.1
Date: Fri, 04 Jul 2025 03:03:17 +0000
Message-ID: <421362.c3034277099@nixpkgs.nixlore.dev>
In-Reply-To: <421362@nixpkgs.nixlore.dev>
References: <421362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421362#issuecomment-3034277099
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'm unsure whether it should be called 24.0.1 or 24.30+11

The version output from `java -version` for this build is:

```
openjdk version "24.0.1" 2025-04-15
OpenJDK Runtime Environment Zulu24.30+11-CA (build 24.0.1+9)
OpenJDK 64-Bit Server VM Zulu24.30+11-CA (build 24.0.1+9, mixed mode, sharing)
```

The current version of `jdk24` according to `search.nixos.org` is `24.0.1+9`. The Zulu API supports both the Zulu versioning scheme (`Zulu24.30+11-CA`) and the standard JDK versioning scheme (`24.0.1+9`) -- we should probably update our Zulu builds to add the `+n`, but I think that should be discussed and possibly implemented after this PR.
