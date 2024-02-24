From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-poi: init at 0.9.8
Date: Sat, 24 Feb 2024 14:56:10 +0000
Message-ID: <290766.rc1501573393@nixpkgs.nixlore.dev>
In-Reply-To: <290766.patch.a9bfb0a872e6@nixpkgs.nixlore.dev>
References: <290766@nixpkgs.nixlore.dev> <290766.patch.a9bfb0a872e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290766#discussion_r1501573393
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-poi/package.nix b/pkgs/by-name/gh/gh-poi/package.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, fetchFromGitHub
> +, buildGoModule
> +, testers
> +, gh-poi

```suggestion
```
