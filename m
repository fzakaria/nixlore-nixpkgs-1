From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik,authentik-outposts.ldap: 2023.10.7 -> 2024.2.2
Date: Wed, 06 Mar 2024 11:53:22 +0000
Message-ID: <292109.rc1514338505@nixpkgs.nixlore.dev>
In-Reply-To: <292109.patch.1c6325cb744a@nixpkgs.nixlore.dev>
References: <292109@nixpkgs.nixlore.dev> <292109.patch.1c6325cb744a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292109#discussion_r1514338505
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -11,13 +11,13 @@
>  , makeWrapper }:
>  
>  let
> -  version = "2023.10.7";
> +  version = "2024.2.1";

```suggestion
  version = "2024.2.2";
```

Version `2024.2.2` is already out with some fixes: [2024.2.1...version/2024.2.2](https://github.com/goauthentik/authentik/compare/version/2024.2.1...version/2024.2.2)

There are no dependency changes, so only the source hash needs to be updated.
