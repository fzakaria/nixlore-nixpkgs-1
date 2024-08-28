From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aegisub: 3.3.3 -> 11
Date: Wed, 28 Aug 2024 00:49:36 +0000
Message-ID: <337703.rc1733730457@nixpkgs.nixlore.dev>
In-Reply-To: <337703.patch.4bc0221d6023@nixpkgs.nixlore.dev>
References: <337703@nixpkgs.nixlore.dev> <337703.patch.4bc0221d6023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337703#discussion_r1733730457
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
> @@ -1,158 +1,295 @@
> [...]
> +      meson subprojects packagefiles --apply wxWidgets
> +    '';
> 
>    meta = {
> -    homepage = "https://github.com/wangqr/Aegisub";
> -    description = "Advanced subtitle editor; wangqr's fork";
> +    homepage = "https://github.com/arch1t3cht/Aegisub";
> +    description = "An advanced subtitle editor; arch1t3cht's fork";

```suggestion
    description = "Advanced subtitle editor; arch1t3cht's fork";
```

Recent directives do not allow indefinite articles at the beginning.
