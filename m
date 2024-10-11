From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshBootstrapTools.bootstrapTools: update for new SDK pattern
Date: Fri, 11 Oct 2024 22:21:47 +0000
Message-ID: <348000.c2408191223@nixpkgs.nixlore.dev>
In-Reply-To: <348000@nixpkgs.nixlore.dev>
References: <348000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348000#issuecomment-2408191223
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following will build the bootstrap tools then rebuild the stdenv with them. Note that you’ll probably also have to rebuild the stdenv first since this is going to staging due to depending on the new SDK stuff.

```
nix build 'github:NixOS/nixpkgs?ref=pull/348000/merge#freshBootstrapTools.test-pkgs.stdenv'
```
