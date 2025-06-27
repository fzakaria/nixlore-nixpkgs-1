From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] thunderbird-latest: 138.0.1 -> 139.0.2
Date: Fri, 27 Jun 2025 18:13:22 +0000
Message-ID: <418647.c3013988113@nixpkgs.nixlore.dev>
In-Reply-To: <418647@nixpkgs.nixlore.dev>
References: <418647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418647#issuecomment-3013988113
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expect it should work on 24.11 systems, at least.

For me, it starts up on unstable fine except for some of this:

```
$ thunderbird
[GFX1-]: glxtest: libpci missing
[GFX1-]: glxtest: libEGL missing
[GFX1-]: glxtest: EGL test failed
[GFX1-]: No GPUs detected via PCI
```

I assume that's because it's started unwrapped (?)
