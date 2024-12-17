From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recon-ng: init at 5.1.2
Date: Tue, 17 Dec 2024 03:06:30 +0000
Message-ID: <365416.rc1887834408@nixpkgs.nixlore.dev>
In-Reply-To: <365416.patch.e48f0a6eb584@nixpkgs.nixlore.dev>
References: <365416@nixpkgs.nixlore.dev> <365416.patch.e48f0a6eb584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365416#discussion_r1887834408
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recon-ng/package.nix b/pkgs/by-name/re/recon-ng/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  patches = [
> +    # Support python 3.12
> +    # https://github.com/lanmaster53/recon-ng/pull/218
> +    # This is merged and can be removed when updating
> +    (fetchpatch {
> +      name = "fix_python12.patch";
> +      url = "https://github.com/lanmaster53/recon-ng/commit/369c8677eb28be696b613c09e7ddc9952d35304a.patch";
> +      hash = "sha256-e8BTRkwb42mTTwivZ0sTxVw1hnYCUVInmy91jyVc/tw=";

```suggestion
      url = "https://github.com/lanmaster53/recon-ng/commit/e31c30e5c314cbc5e57a13f9d3ddf29afafc4cb3.patch";
      hash = "";
```

Use merged commit
