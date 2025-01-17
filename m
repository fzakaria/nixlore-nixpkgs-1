From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hawkthorne-journey: init at 1.1.0
Date: Fri, 17 Jan 2025 13:04:51 +0000
Message-ID: <374513.rc1920162464@nixpkgs.nixlore.dev>
In-Reply-To: <374513.patch.c7c6b372e94e@nixpkgs.nixlore.dev>
References: <374513@nixpkgs.nixlore.dev> <374513.patch.c7c6b372e94e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374513#discussion_r1920162464
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hawkthorne-journey/package.nix b/pkgs/by-name/ha/hawkthorne-journey/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    pname = "tmx2lua";
> +    version = "1.0.1";
> +
> +    src = fetchFromGitHub {
> +      owner = "hawkthorne";
> +      repo = "tmx2lua";
> +      rev = "v${version}";
> +      sha256 = "sha256-vORmsr1hcdPzZYZZJ9GTOJ5B/fT2sp47Kc1dzbgDW9M=";

```suggestion
      hash = "sha256-vORmsr1hcdPzZYZZJ9GTOJ5B/fT2sp47Kc1dzbgDW9M=";
```
