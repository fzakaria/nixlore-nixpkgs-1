From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] analyzeMFT: init at 4.0.0
Date: Fri, 02 Aug 2024 12:55:48 +0000
Message-ID: <331325.rc1701811937@nixpkgs.nixlore.dev>
In-Reply-To: <331325.patch.7734552579fe@nixpkgs.nixlore.dev>
References: <331325@nixpkgs.nixlore.dev> <331325.patch.7734552579fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331325#discussion_r1701811937
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/analyzeMFT/default.nix b/pkgs/tools/security/analyzeMFT/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Tool to parse the MFT file from an NTFS filesystem";
> +    homepage = "https://github.com/rowingdude/analyzeMFT";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ MikeHorn-git ];

```suggestion
    maintainers = with lib.maintainers; [ mikehorn ];
```
In order to be consisted with `maintainer-list.nix`
