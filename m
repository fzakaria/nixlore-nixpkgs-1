From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] endless-sky: 0.10.10 -> 0.10.12
Date: Sun, 23 Mar 2025 10:40:48 +0000
Message-ID: <388189.rc2009073827@nixpkgs.nixlore.dev>
In-Reply-To: <388189.patch.f7a0b1a49105@nixpkgs.nixlore.dev>
References: <388189@nixpkgs.nixlore.dev> <388189.patch.f7a0b1a49105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388189#discussion_r2009073827
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/endless-sky/package.nix b/pkgs/by-name/en/endless-sky/package.nix
> @@ -14,13 +14,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "endless-sky";
>      repo = "endless-sky";
> -    rev = "v${version}";
> -    sha256 = "sha256-FjQluOFU+fPr4/3WveScRRabDjD/bq8YmXvCU9w9yo8=";
> +    tag = "v${version}";
> +    hash = "sha256-wulDRzYDteMsL7P18EOl0DiQUMbVaSyVpJ2kWyfAHdY=";

```suggestion
    hash = "sha256-cT/bklRGQnS9Nm8J0oH1mG20JQOe58FAAHToNDpvPpQ=";
```
Did you move the tag after release? Otherwise I don't really understand why the hash would have changed.
