From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edmarketconnector: init at 5.13.1
Date: Sat, 19 Apr 2025 19:20:10 +0000
Message-ID: <386646.c2816833314@nixpkgs.nixlore.dev>
In-Reply-To: <386646@nixpkgs.nixlore.dev>
References: <386646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386646#issuecomment-2816833314
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed a new issue that appeared after rebasing on master:

```nix
error: Alias pythonPackages is still in python-packages.nix
```

[Someone disabled aliases](https://github.com/NixOS/nixpkgs/pull/394838) which were for things like `pythonPackages` and didn't put it in the release notes so I was only able to fix this by someone sending me a link on Discord...

@ToasterUwU can you test please?
