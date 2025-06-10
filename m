From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talhelper: init at 3.0.28
Date: Tue, 10 Jun 2025 06:51:20 +0000
Message-ID: <415419.rc2137054665@nixpkgs.nixlore.dev>
In-Reply-To: <415419.patch.1781d084cbf1@nixpkgs.nixlore.dev>
References: <415419@nixpkgs.nixlore.dev> <415419.patch.1781d084cbf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415419#discussion_r2137054665
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talhelper/package.nix b/pkgs/by-name/ta/talhelper/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "talhelper";
> +  version = "3.0.28";
> +
> +  src = fetchFromGitHub {
> +    owner = "budimanjojo";
> +    repo = "talhelper";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
