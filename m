From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svox: 2018-02-14 -> 2021-05-06 + darwin fix
Date: Sat, 01 Mar 2025 14:57:07 +0000
Message-ID: <375450.rc1976433706@nixpkgs.nixlore.dev>
In-Reply-To: <375450.patch.39bb5cb5c89d@nixpkgs.nixlore.dev>
References: <375450@nixpkgs.nixlore.dev> <375450.patch.39bb5cb5c89d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375450#discussion_r1976433706
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svox/package.nix b/pkgs/by-name/sv/svox/package.nix
> @@ -8,16 +8,20 @@
> [...]
> -    rev = "e3ba46009ee868911fa0b53db672a55f9cc13b1c";
> -    sha256 = "0k3m7vh1ak9gmxd83x29cvhzfkybgz5hnlhd9xj19l1bjyx84s8v";
> +    rev = "21089d223e177ba3cb7e385db8613a093dff74b5";
> +    hash = "sha256-NmmYa3mVUSMsLC1blFAET3zLY66anGY2ff6ZQ424h1s=";
>    };
>  
> +  patches = [
> +    ./fix-compilation-darwin.patch

Add link so that future updates can follow the upstreaming status:

```suggestion
    # https://github.com/ihuguet/picotts/pull/14
    ./fix-compilation-darwin.patch
```
