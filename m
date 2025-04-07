From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] letsdns: init at 1.2.1
Date: Mon, 07 Apr 2025 00:26:43 +0000
Message-ID: <396558.rc2030319775@nixpkgs.nixlore.dev>
In-Reply-To: <396558.patch.9f085433f6fd@nixpkgs.nixlore.dev>
References: <396558@nixpkgs.nixlore.dev> <396558.patch.9f085433f6fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396558#discussion_r2030319775
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/letsdns/package.nix b/pkgs/by-name/le/letsdns/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    python3Packages.pytestCheckHook
> +    versionCheckHook
> +  ];
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  dependencies = with python3Packages; [
```
use of propogatedBuildInputs is discouraged
