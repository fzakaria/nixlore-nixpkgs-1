From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frequest: init at 1.2a
Date: Sun, 31 Dec 2023 01:24:49 +0000
Message-ID: <277814.rc1438769541@nixpkgs.nixlore.dev>
In-Reply-To: <277814.patch.d5294127e999@nixpkgs.nixlore.dev>
References: <277814@nixpkgs.nixlore.dev> <277814.patch.d5294127e999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277814#discussion_r1438769541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frequest/package.nix b/pkgs/by-name/fr/frequest/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    name = "CommonUtils";
> +    repo = "CommonUtils";
> +    rev = "53970984f6538d78350be1b9426032bcb5bcf818";
> +    hash = "sha256-nRv9DriSOuAiWhy+KkOVNEz5oSgNNNJZqk8sNwgbx8U=";
> +  };
> +
> +in stdenv.mkDerivation {
> +

```suggestion
```
