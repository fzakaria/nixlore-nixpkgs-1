From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add kiara as maintainer
Date: Sat, 09 Nov 2024 20:01:20 +0000
Message-ID: <354769.rc1835510275@nixpkgs.nixlore.dev>
In-Reply-To: <354769.patch.b558f6bd4046@nixpkgs.nixlore.dev>
References: <354769@nixpkgs.nixlore.dev> <354769.patch.b558f6bd4046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354769#discussion_r1835510275
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11429,6 +11429,14 @@
>      name = "Khushraj Rathod";
>      keys = [ { fingerprint = "1988 3FD8 EA2E B4EC 0A93  1E22 B77B 2A40 E770 2F19"; } ];
>    };
> +  kiara = {
> +    name = "kiara";
> +    handle = "kiara";

This is not a valid attribute here: https://github.com/NixOS/nixpkgs/blob/50cff47c417ca9530671786e14038d39a9e08762/maintainers/maintainer-list.nix#L5-L16

The handle you want to use is the attribute name under which you put this attrset, so `kiara = { /* ... */ };` means `kiara` is already your handle.

```suggestion
```
