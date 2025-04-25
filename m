From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fp16: init at 0-unstable-2024-20-06
Date: Fri, 25 Apr 2025 09:34:53 +0000
Message-ID: <393036.rc2059902316@nixpkgs.nixlore.dev>
In-Reply-To: <393036.patch.45e31c2cd129@nixpkgs.nixlore.dev>
References: <393036@nixpkgs.nixlore.dev> <393036.patch.45e31c2cd129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393036#discussion_r2059902316
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fp/fp16/package.nix b/pkgs/by-name/fp/fp16/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "fp16";
> +  # 0-unstable-2024-20-06
> +  version = "98b0a46bce017382a6351a19577ec43a715b6835";
> +
> +  src = fetchFromGitHub {
> +    owner = "Maratyszcza";
> +    repo = "FP16";
> +    rev = "${finalAttrs.version}";

```suggestion
    rev = "98b0a46bce017382a6351a19577ec43a715b6835";
```
