From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages: update font related packages (fonttools, ufoprocessor, afdko, fontpens)
Date: Mon, 09 Dec 2024 17:31:32 +0000
Message-ID: <363578.rc1876397124@nixpkgs.nixlore.dev>
In-Reply-To: <363578.patch.0a41c15b2e40@nixpkgs.nixlore.dev>
References: <363578@nixpkgs.nixlore.dev> <363578.patch.0a41c15b2e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363578#discussion_r1876397124
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
> @@ -36,7 +36,7 @@ buildPythonPackage rec {
>      owner = "adobe-type-tools";
>      repo = "afdko";
>      rev = "refs/tags/${version}";

```suggestion
    tag = version;
```
