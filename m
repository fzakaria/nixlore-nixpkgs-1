From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fooyin: init at 0.4.1
Date: Thu, 16 May 2024 12:33:00 +0000
Message-ID: <311879.rc1603260935@nixpkgs.nixlore.dev>
In-Reply-To: <311879.patch.317d2051ca6d@nixpkgs.nixlore.dev>
References: <311879@nixpkgs.nixlore.dev> <311879.patch.317d2051ca6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311879#discussion_r1603260935
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pname = "fooyin";
> +  version = "0.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ludouzi";
> +    repo = "fooyin";
> +    rev = "v" + finalAttrs.version;
> +    hash = "sha256-lvqnFuZMM1Z7rGW63bVRbradtqIX+QPPvsQZ70s/3YU=";

```suggestion
    hash = "sha256-1U7eqXVcp0lO/X92oNQ3mWdozgJ1eroQPojscSWH6+I=";
```
