From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau-beta: init at 0.1.564
Date: Wed, 16 Jul 2025 06:05:48 +0000
Message-ID: <425527.rc2209337923@nixpkgs.nixlore.dev>
In-Reply-To: <425527.patch.6033906755e9@nixpkgs.nixlore.dev>
References: <425527@nixpkgs.nixlore.dev> <425527.patch.6033906755e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425527#discussion_r2209337923
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openutau-beta/package.nix b/pkgs/by-name/op/openutau-beta/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +buildDotnetModule rec {
> +  pname = "OpenUtau";
> +  version = "0.1.550";
> +
> +  src = fetchFromGitHub {
> +    owner = "stakira";
> +    repo = "OpenUtau";
> +    rev = version;

```suggestion
    tag = version;
```
