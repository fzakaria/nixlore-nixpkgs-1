From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mybbscan: init at 3.2.0
Date: Sun, 07 Jul 2024 08:51:00 +0000
Message-ID: <325187.rc1667641697@nixpkgs.nixlore.dev>
In-Reply-To: <325187.patch.def4dee7a5c4@nixpkgs.nixlore.dev>
References: <325187@nixpkgs.nixlore.dev> <325187.patch.def4dee7a5c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325187#discussion_r1667641697
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mybbscan/package.nix b/pkgs/by-name/my/mybbscan/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "my-b-bscan";
> +  version = "3.2.0";
> +  pyproject = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "0xB9";
> +    repo = "MyBBscan";
> +    rev = "v${version}";

Helps to avoid branch/tag confusion.

```suggestion
    rev = "refs/tags/v${version}";
```
