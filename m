From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookstack: 24.05.2 -> 24.05.4
Date: Tue, 03 Sep 2024 12:06:52 +0000
Message-ID: <338990.rc1741940771@nixpkgs.nixlore.dev>
In-Reply-To: <338990.patch.a8f5ef66e5d6@nixpkgs.nixlore.dev>
References: <338990@nixpkgs.nixlore.dev> <338990.patch.a8f5ef66e5d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338990#discussion_r1741940771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/bookstack/default.nix b/pkgs/servers/web-apps/bookstack/default.nix
> @@ -16,13 +16,13 @@ let
> [...]
> +  version = "24.05.4";
>  
>    src = fetchFromGitHub {
>      owner = "bookstackapp";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "13yln6b5j9plkcrp1mwfvgcv67gm2ayb2l2grhw2h4ncqnvmxhwv";
> +    sha256 = "1aa4im2khxycv5i2ff23ss91p4kr7d2a4yhjm0k0n6av64zhz2x3";

```suggestion
    hash = "sha256-o4sPPzFbGQsmqBJ6okQ7eZIbktZDOCdi2cx3OEWNRKk=";
```
