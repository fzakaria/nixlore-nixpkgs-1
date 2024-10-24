From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.codecov: drop
Date: Thu, 24 Oct 2024 12:52:18 +0000
Message-ID: <350862.rc1814924622@nixpkgs.nixlore.dev>
In-Reply-To: <350862.rc1814763480@nixpkgs.nixlore.dev>
References: <350862@nixpkgs.nixlore.dev> <350862.rc1814763480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350862#discussion_r1814924622
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2434,8 +2434,6 @@ self: super: with self; {
>  
>    cocotb-bus = callPackage ../development/python-modules/cocotb-bus { };
>  
> -  codecov = callPackage ../development/python-modules/codecov { };

Suggestion:

```nix
  codecov = throw "codecov has been removed, as it was deprecated and broken since February 2022"; # added 2024-10-24
```
