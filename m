From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Mon, 18 Mar 2024 09:16:34 +0000
Message-ID: <295646.rc1528148410@nixpkgs.nixlore.dev>
In-Reply-To: <295646.patch.609376b08479@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.patch.609376b08479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1528148410
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockcraft/package.nix b/pkgs/by-name/ro/rockcraft/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "rockcraft";
> +  version = "1.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "canonical";
> +    repo = "rockcraft";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-f6qLvk5cebHjZx51nJYYAwILGCTyj6FKlb3HGt6iz4M=";

```suggestion
    hash = "sha256-f6qLvk5cebHjZx51nJYYAwILGCTyj6FKlb3HGt6iz4M=";
```
