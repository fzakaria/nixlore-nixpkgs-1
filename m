From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] har-to-k6: init at 0.14.10
Date: Mon, 27 Jan 2025 21:54:43 +0000
Message-ID: <374901.rc1931237028@nixpkgs.nixlore.dev>
In-Reply-To: <374901.patch.fb944e3cb758@nixpkgs.nixlore.dev>
References: <374901@nixpkgs.nixlore.dev> <374901.patch.fb944e3cb758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374901#discussion_r1931237028
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/har-to-k6/package.nix b/pkgs/by-name/ha/har-to-k6/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +buildNpmPackage rec {
> +  pname = "har-to-k6";
> +  version = "0.14.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "grafana";
> +    repo = pname;

```suggestion
    repo = "har-to-k6";
```
