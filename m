From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.humanize: 4.11.0 -> 4.12.1
Date: Sat, 08 Mar 2025 01:29:21 +0000
Message-ID: <385003.rc1985916510@nixpkgs.nixlore.dev>
In-Reply-To: <385003.patch.b01140c46b56@nixpkgs.nixlore.dev>
References: <385003@nixpkgs.nixlore.dev> <385003.patch.b01140c46b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385003#discussion_r1985916510
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/humanize/default.nix b/pkgs/development/python-modules/humanize/default.nix
> @@ -22,7 +22,7 @@ buildPythonPackage rec {
>      owner = "python-humanize";
>      repo = pname;

`repo` shouldn't be determined by `pname`.

```suggestion
    repo = "humanize";
```
