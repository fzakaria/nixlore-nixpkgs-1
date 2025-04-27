From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] clairvoyant: 3.1.8 -> 3.1.10
Date: Sun, 27 Apr 2025 19:19:39 +0000
Message-ID: <386726.c2833602372@nixpkgs.nixlore.dev>
In-Reply-To: <386726@nixpkgs.nixlore.dev>
References: <386726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386726#issuecomment-2833602372
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Waiting on #394774

That's done, but the PR now fails with this:

```
       > Run-time dependency libportal found: NO
       >
       > meson.build:69:4: ERROR: Dependency lookup for libportal with method 'pkgconfig' failed: Invalid version, need 'libportal' ['>=0.9.1'] found '0.8.1'.
       >
```
