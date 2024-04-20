From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sold: init at 0-unstable-2024-02-22
Date: Sat, 20 Apr 2024 05:11:08 +0000
Message-ID: <297741.rc1573158361@nixpkgs.nixlore.dev>
In-Reply-To: <297741.patch.3dc429a5f92e@nixpkgs.nixlore.dev>
References: <297741@nixpkgs.nixlore.dev> <297741.patch.3dc429a5f92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297741#discussion_r1573158361
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sold/package.nix b/pkgs/by-name/so/sold/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "sold";
> +  version = "0-unstable-2024-02-22";
> +
> +  src = fetchFromGitHub {
> +    owner = "bluewhalesystems";
> +    repo = pname;

```suggestion
    repo = "sold";
```
