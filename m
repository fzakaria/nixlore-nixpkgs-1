From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-bootchart: init at 235
Date: Wed, 21 May 2025 16:43:43 +0000
Message-ID: <409448.rc2100745467@nixpkgs.nixlore.dev>
In-Reply-To: <409448.patch.f2995689ecdc@nixpkgs.nixlore.dev>
References: <409448@nixpkgs.nixlore.dev> <409448.patch.f2995689ecdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409448#discussion_r2100745467
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-bootchart/package.nix b/pkgs/by-name/sy/systemd-bootchart/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "systemd-bootchart";
> +  version = "235";
> +
> +  src = fetchFromGitHub {
> +    owner = "systemd";
> +    repo = "systemd-bootchart";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-1h6/Q6ShfJbu/DXENIe5GAQiZp4jlOAg6SAR36cmg2I=";

```suggestion
    hash = "sha256-1h6/Q6ShfJbu/DXENIe5GAQiZp4jlOAg6SAR36cmg2I=";
```
