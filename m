From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] altdns: init at unstable-2021-09-09
Date: Tue, 16 Jan 2024 19:19:35 +0000
Message-ID: <280967.rc1453899269@nixpkgs.nixlore.dev>
In-Reply-To: <280967.patch.0358cfe0b517@nixpkgs.nixlore.dev>
References: <280967@nixpkgs.nixlore.dev> <280967.patch.0358cfe0b517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280967#discussion_r1453899269
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/altdns/package.nix b/pkgs/by-name/al/altdns/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    repo = "altdns";
> +    rev = "8c1de0fa8365153832bb58d74475caa15d2d077a";
> +    hash = "sha256-ElY6AZ7IBnOh7sRWNSQNmq7AYGlnjvYRn8/U+29BwWA=";
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    setuptools
> +    wheel

Usually not needed for plain Python modules/tools.

```suggestion
    wheel
```
