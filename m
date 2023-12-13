From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mugshot: init at 0.4.3
Date: Wed, 13 Dec 2023 02:02:57 +0000
Message-ID: <273370.rc1424764753@nixpkgs.nixlore.dev>
In-Reply-To: <273370.patch.9eae4efefaf7@nixpkgs.nixlore.dev>
References: <273370@nixpkgs.nixlore.dev> <273370.patch.9eae4efefaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273370#discussion_r1424764753
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mugshot/package.nix b/pkgs/by-name/mu/mugshot/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  version = "0.4.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "bluesabre";
> +    repo = "mugshot";
> +    rev = "mugshot-${version}";
> +    sha256 = "sha256-RjD7IUBHqmB4DJ1abATYDPZLIHVwiXblWvWcq6xjhQk=";

```suggestion
    hash = "sha256-RjD7IUBHqmB4DJ1abATYDPZLIHVwiXblWvWcq6xjhQk=";
```
