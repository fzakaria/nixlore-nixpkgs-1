From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Mon, 22 Apr 2024 14:12:09 +0000
Message-ID: <276695.c2069597328@nixpkgs.nixlore.dev>
In-Reply-To: <276695@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#issuecomment-2069597328
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you give an example of how to install `azure-cli` with an extension in a `configuration.nix`?

@mpcusack This PR added a release note with an example that should hopefully work:


```nix
environment.systemPackages = [
  (azure-cli.withExtensions [ azure-cli.extensions.aks-preview ]);
];
```
