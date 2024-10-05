From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Sat, 05 Oct 2024 18:17:22 +0000
Message-ID: <346680.rc1788656658@nixpkgs.nixlore.dev>
In-Reply-To: <346680.patch.b8c086008602@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev> <346680.patch.b8c086008602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#discussion_r1788656658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6516,16 +6527,7 @@ with pkgs;
> [...]
> -      mozcdic-ut-jawiki
> -      mozcdic-ut-neologd
> -      mozcdic-ut-personal-names
> -      mozcdic-ut-place-names
> -      mozcdic-ut-skk-jisyo
> -      mozcdic-ut-sudachidict
> -    ]; };
> +    inherit mozc-ut;

```suggestion
    inherit mozc mozc-ut;
```
