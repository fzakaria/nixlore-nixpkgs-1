From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Fri, 29 Dec 2023 01:57:07 +0000
Message-ID: <277394.rc1437947271@nixpkgs.nixlore.dev>
In-Reply-To: <277394@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1437947271
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backgroundremover/default.nix b/pkgs/development/python-modules/backgroundremover/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    certifi
> +    charset-normalizer
> +    ffmpeg-python
> +    filelock
> +    filetype
> +    gdown

```suggestion
```
It does not need `gdown`.
