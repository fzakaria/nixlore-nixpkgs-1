From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temurin-bin: add version 25 (early access)
Date: Fri, 14 Feb 2025 14:55:20 +0000
Message-ID: <368598.c2659539754@nixpkgs.nixlore.dev>
In-Reply-To: <368598@nixpkgs.nixlore.dev>
References: <368598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368598#issuecomment-2659539754
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no indication in `meta` that the new JDK version is an early access build. You would need to know that "24, build 9" is an EA version.

I've updated the attribute names to make this more obvious. Is there a particular convention with which it should be included in the `meta` specifically? It's also pretty clear in `java --version`:

```
openjdk 24-beta 2025-03-18
OpenJDK Runtime Environment Temurin-24+9-202408011942 (build 24-beta+9-ea)
OpenJDK 64-Bit Server VM Temurin-24+9-202408011942 (build 24-beta+9-ea, mixed mode, sharing)
```

(pretty surprising to see 2025-03-18 in there - but that doesn't seem to have anything to do with this particular PR :) )
