From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] gimp3: 3.0.2 -> 3.0.4
Date: Fri, 27 Jun 2025 20:04:58 +0000
Message-ID: <418768.c3014239824@nixpkgs.nixlore.dev>
In-Reply-To: <418768@nixpkgs.nixlore.dev>
References: <418768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418768#issuecomment-3014239824
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with:

```
       > Run-time dependency babl-0.1 found: NO (tried pkgconfig and cmake)
       > Run-time dependency babl found: NO (tried pkgconfig)
       >
       > meson.build:408:20: ERROR: Dependency "babl" not found, tried pkgconfig
```
