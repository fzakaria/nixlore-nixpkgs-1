From: "rcmlz" <rcmlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Mon, 05 Aug 2024 11:54:11 +0000
Message-ID: <326102.c2268892869@nixpkgs.nixlore.dev>
In-Reply-To: <326102@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#issuecomment-2268892869
X-GitHub-Login: rcmlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@auroraanna - so we leave it as it is? Is this PR ready to proceed? At the moment I use

```bash
nix run github:nixos/nixpkgs/pull/326102/head#filius --extra-experimental-features "nix-command flakes"
```
which is sort of ok, but of course would be better to have it in the standard packages.
