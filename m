From: "Sylonin" <Sylonin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Mon, 19 Aug 2024 20:17:09 +0000
Message-ID: <334638.c2297373993@nixpkgs.nixlore.dev>
In-Reply-To: <334638@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#issuecomment-2297373993
X-GitHub-Login: Sylonin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I find out what package is pulling `olm` in? `nix why-depends` states:

```
❯ nix why-depends /run/current-system 'nixpkgs#olm'
this path will be fetched (0.10 MiB download, 0.27 MiB unpacked):
  /nix/store/df6cc3ax2m1jzyns46y0hi8c4zg0a4m2-olm-3.2.16
'/nix/store/7j6l14xjkwa7iha943x8nff837356xz5-nixos-system-pear-24.11pre-git' does not depend on 'flake:nixpkgs#olm'
```

and I don't have any packages that depend on `olm` installed (I went through every page of https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+olm&type=code to be sure)
but I still get the warning...
