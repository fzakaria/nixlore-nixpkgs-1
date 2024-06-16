From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elia: init at 1.9.0
Date: Sun, 16 Jun 2024 07:25:40 +0000
Message-ID: <317782.rc1641648388@nixpkgs.nixlore.dev>
In-Reply-To: <317782.patch.471d09298ebf@nixpkgs.nixlore.dev>
References: <317782@nixpkgs.nixlore.dev> <317782.patch.471d09298ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317782#discussion_r1641648388
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elia/package.nix b/pkgs/by-name/el/elia/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "elia";
> +  version = "1.7.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "darrenburns";
> +    repo = "elia";
> +    rev = version;

Helps to handle branch/tag confusion.

```suggestion
    rev = "refs/tags/${version}";
```
