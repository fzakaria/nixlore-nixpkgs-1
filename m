From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-cpp: 1.1.0 -> 1.3.0, reformat, finalAttrs, fix pkgsStatic
Date: Mon, 09 Dec 2024 00:57:26 +0000
Message-ID: <363342.rc1875130971@nixpkgs.nixlore.dev>
In-Reply-To: <363342.patch.73b7d880f14c@nixpkgs.nixlore.dev>
References: <363342@nixpkgs.nixlore.dev> <363342.patch.73b7d880f14c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363342#discussion_r1875130971
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-cpp/package.nix b/pkgs/by-name/pr/prometheus-cpp/package.nix
> @@ -1,46 +1,54 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "jupp0r";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-qx6oBxd0YrUyFq+7ArnKBqOwrl5X8RS9nErhRDUJ7+8=";
> +    repo = "prometheus-cpp";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-XQ8N+affKVqn/hrMHWg0eN+0Op6m9ZdVNNAW0GpDAng=";

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-XQ8N+affKVqn/hrMHWg0eN+0Op6m9ZdVNNAW0GpDAng=";
```
Would be nice to use these instead
