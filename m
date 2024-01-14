From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] altdns: init at unstable-2021-09-09
Date: Sun, 14 Jan 2024 18:24:59 +0000
Message-ID: <280967.rc1451781652@nixpkgs.nixlore.dev>
In-Reply-To: <280967.patch.0358cfe0b517@nixpkgs.nixlore.dev>
References: <280967@nixpkgs.nixlore.dev> <280967.patch.0358cfe0b517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280967#discussion_r1451781652
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/altdns/package.nix b/pkgs/by-name/al/altdns/package.nix
> @@ -0,0 +1,55 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

```suggestion
python3.pkgs.buildPythonApplication {
```
It isn't being used.
