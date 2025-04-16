From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphhopper: init at 10.2
Date: Wed, 16 Apr 2025 07:06:17 +0000
Message-ID: <394116.rc2046229003@nixpkgs.nixlore.dev>
In-Reply-To: <394116.patch.9510aef293a4@nixpkgs.nixlore.dev>
References: <394116@nixpkgs.nixlore.dev> <394116.patch.9510aef293a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394116#discussion_r2046229003
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2607,6 +2607,13 @@
>      githubId = 31864305;
>      name = "William Hai";
>    };
> +  baileylu = {
> +    name = "Luke Bailey";
> +

I suggest to remove this empty line in case there is no particular reason for it

```suggestion
```
