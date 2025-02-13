From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pomegranate: 0.14.8 -> 1.1.0
Date: Thu, 13 Feb 2025 00:04:27 +0000
Message-ID: <381588.c2655121989@nixpkgs.nixlore.dev>
In-Reply-To: <381588@nixpkgs.nixlore.dev>
References: <381588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381588#issuecomment-2655121989
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is https://github.com/jmschrei/pomegranate/releases/tag/v0.15.0, which allegedly fixes the issue.
>
> Edit: doesn't seem to work with numpy 2.0 either....

Indeed, I was trying right now:
```
ERROR Missing dependencies:
        numpy<2.0,>=1.20.0
        numpy<2.0.0
```
