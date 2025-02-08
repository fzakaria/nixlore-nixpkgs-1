From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.custom-components.garmin_connect: 0.2.22 -> 0.2.30
Date: Sat, 08 Feb 2025 20:17:40 +0000
Message-ID: <377725.rc1947940935@nixpkgs.nixlore.dev>
In-Reply-To: <377725.patch.5fbc5589c075@nixpkgs.nixlore.dev>
References: <377725@nixpkgs.nixlore.dev> <377725.patch.5fbc5589c075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377725#discussion_r1947940935
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix b/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix
> @@ -6,16 +6,16 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "cyberjunky";
>      repo = "home-assistant-garmin_connect";
> -    rev = "d42edcabc67ba6a7f960e849c8aaec1aabef87c0";
> -    hash = "sha256-KqbP6TpH9B0/AjtsW5TcWSNgUhND+w8rO6X8fHqtsDI=";
> +    tag = version;
> +    hash = "sha256-0zyOcuVgso086xME9H8L9OH2st7FqrPWOi6kksTM/f4=";

```suggestion
    hash = "sha256-Gxz0mKVgs2o7IlhGJkz4JlKRb448IRFqK87Kn+Gebkk=";
```
