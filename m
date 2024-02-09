From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Fri, 09 Feb 2024 22:29:40 +0000
Message-ID: <287593.rc1484861234@nixpkgs.nixlore.dev>
In-Reply-To: <287593.patch.445d7f2f8252@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.patch.445d7f2f8252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1484861234
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +}:
> +
> +let
> +  pname = "autobrr";
> +  version = "1.36.0";
> +  src = fetchFromGitHub {
> +    owner = "autobrr";
> +    repo = pname;

```suggestion
    repo = "autobrr";
```
