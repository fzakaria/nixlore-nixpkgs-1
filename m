From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] customtkinter: build from source
Date: Sat, 10 Aug 2024 22:44:15 +0000
Message-ID: <333720.c2282303010@nixpkgs.nixlore.dev>
In-Reply-To: <333720@nixpkgs.nixlore.dev>
References: <333720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333720#issuecomment-2282303010
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a merge blocker but do you know how I could fix this warning?

```
********************************************************************************
############################
# Package would be ignored #
############################
Python recognizes 'customtkinter.assets.fonts.Roboto' as an importable package[^1],
but it is absent from setuptools' `packages` configuration.
```

~As this is causing an issue where a Roboto font can't be used in `koboldcpp`~ *(It seems like it's something else)*
