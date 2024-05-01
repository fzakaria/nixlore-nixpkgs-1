From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotestsum: 1.10.1 -> 1.11.0
Date: Wed, 01 May 2024 07:39:34 +0000
Message-ID: <307844.rc1585981337@nixpkgs.nixlore.dev>
In-Reply-To: <307844.patch.d47c917fb427@nixpkgs.nixlore.dev>
References: <307844@nixpkgs.nixlore.dev> <307844.patch.d47c917fb427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307844#discussion_r1585981337
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gotestsum/default.nix b/pkgs/development/tools/gotestsum/default.nix
> @@ -2,37 +2,39 @@
> [...]
> -    repo = "gotestsum";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-Sq0ejnX7AJoPf3deBge8PMOq1NlMbw+Ljn145C5MQ+s=";
> -  };
> +    src = fetchFromGitHub {
> +      owner = "gotestyourself";
> +      repo = "gotestsum";
> +      rev = "refs/tags/v${version}";

```suggestion
      rev = "v${version}";
```
