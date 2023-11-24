From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alp: init at 1.1.17
Date: Fri, 24 Nov 2023 11:51:56 +0000
Message-ID: <268588.rc1404271310@nixpkgs.nixlore.dev>
In-Reply-To: <268588.patch.2b87cdd1179e@nixpkgs.nixlore.dev>
References: <268588@nixpkgs.nixlore.dev> <268588.patch.2b87cdd1179e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268588#discussion_r1404271310
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alp/package.nix b/pkgs/by-name/al/alp/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "gernotfeichter";
> +    repo = "alp";
> +    rev = version;
> +    hash = "sha256-7lyWu1bVn7UwLb/Em6VBbg3FrMyxGjebxt5gJhm/xpI=";
> +  };
> +  vendorHash = "sha256-a2CQZKN/rPWh/Pn9gXfSArTCcGST472tsz1Kqm7M4vM=";
> +  sourceRoot = "${src.name}/linux";

```suggestion
  vendorHash = "sha256-a2CQZKN/rPWh/Pn9gXfSArTCcGST472tsz1Kqm7M4vM=";
  
  sourceRoot = "${src.name}/linux";
  
```
