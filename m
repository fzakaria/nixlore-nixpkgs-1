From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] myxer: init at 1.3.0
Date: Wed, 17 Apr 2024 17:56:41 +0000
Message-ID: <304576.rc1569247644@nixpkgs.nixlore.dev>
In-Reply-To: <304576.patch.efd031124d90@nixpkgs.nixlore.dev>
References: <304576@nixpkgs.nixlore.dev> <304576.patch.efd031124d90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304576#discussion_r1569247644
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myxer/package.nix b/pkgs/by-name/my/myxer/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "myxer";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Aurailus";
> +    repo = pname;

```suggestion
    repo = "myxer";
```
