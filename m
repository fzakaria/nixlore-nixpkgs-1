From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aba: init at 0.7.0
Date: Thu, 26 Oct 2023 02:53:04 +0000
Message-ID: <263457.rc1372516990@nixpkgs.nixlore.dev>
In-Reply-To: <263457.patch.82ee010f3e7a@nixpkgs.nixlore.dev>
References: <263457@nixpkgs.nixlore.dev> <263457.patch.82ee010f3e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263457#discussion_r1372516990
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/aba/package.nix b/pkgs/by-name/ab/aba/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  meta = {
> +    description = "An address book for aerc";
> +    homepage = "https://sr.ht/~onemoresuza/aba/";
> +    changelog = "https://git.sr.ht/~onemoresuza/aba/tree/main/item/CHANGELOG.md";
> +    downloadPage = "https://git.sr.ht/~onemoresuza/aba/refs/${version}";
> +    maintainers = with lib.maintainers; [ onemoresuza ];
> +    license = lib.licenses.isc;
> +    platform = lib.platforms.unix;

eval seems to complain about this:

```suggestion
    platforms = lib.platforms.unix;
```
