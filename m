From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsmangler: init at 1.5-unstable-2019-07-24
Date: Sun, 03 Mar 2024 11:53:07 +0000
Message-ID: <290233.c1975134696@nixpkgs.nixlore.dev>
In-Reply-To: <290233@nixpkgs.nixlore.dev>
References: <290233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290233#issuecomment-1975134696
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> having a test would be nice too. from `testers` can add `testVersion`. like this. https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion
> 
> ```nix
>   passthru.tests.version = testers.testVersion {
>     package = finalAttrs.finalPackage;
>     command = "rsmangler --help";
>     version = "rsmangler v ${lib.versions.majorMinor finalAttrs.version}";
>   };
> ```

This code related to tests must be implemented in `package.nix`?
