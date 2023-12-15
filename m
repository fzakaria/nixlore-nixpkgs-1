From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hareThirdParty.hare-ev: init at unstable-2023-10-31
Date: Fri, 15 Dec 2023 18:45:03 +0000
Message-ID: <274505.rc1428356620@nixpkgs.nixlore.dev>
In-Reply-To: <274505.patch.9f1bfb2ad78b@nixpkgs.nixlore.dev>
References: <274505@nixpkgs.nixlore.dev> <274505.patch.9f1bfb2ad78b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274505#discussion_r1428356620
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/hare-third-party/hare-ev/default.nix b/pkgs/development/hare-third-party/hare-ev/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, hare
> +, harec
> +, unstableGitUpdater
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hare-ev";
> +  version = "unstable-2023-10-30";

```suggestion
  version = "unstable-2023-10-05";
```
