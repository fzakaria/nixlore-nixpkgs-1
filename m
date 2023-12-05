From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `recurseIntoAttrs` to `interception-tools-plugins`
Date: Tue, 05 Dec 2023 17:15:38 +0000
Message-ID: <272222.c1841261725@nixpkgs.nixlore.dev>
In-Reply-To: <272222@nixpkgs.nixlore.dev>
References: <272222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272222#issuecomment-1841261725
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I guess one thing, name the commit according to the [commit conventions](https://github.com/NixOS/nixpkgs/tree/master/pkgs#commit-conventions). In this case this would probably be something like

```
interception-tools-plugins: Add recurseIntoAttrs

Makes the plugins be built by Hydra and listed on search.nixos.org
```
