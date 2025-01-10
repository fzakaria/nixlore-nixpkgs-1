From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.3.1.5673 -> 6.2.11.5069 (x86_64-linux only)
Date: Fri, 10 Jan 2025 00:36:36 +0000
Message-ID: <372511.c2581509346@nixpkgs.nixlore.dev>
In-Reply-To: <372511@nixpkgs.nixlore.dev>
References: <372511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372511#issuecomment-2581509346
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ecotechie could you rewrite the commit in [the appropriate style](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions), maybe something like this:

```
zoom-us: 6.3.1.5673 -> 6.2.11.5069 (x86_64-linux only)

Downgrade the version of Zoom on x86_64-linux due to OOM issues
```
