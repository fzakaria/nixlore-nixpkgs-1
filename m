From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedgedriver: init at 130.0.2849.1
Date: Fri, 18 Oct 2024 22:41:46 +0000
Message-ID: <348821.rc1807073666@nixpkgs.nixlore.dev>
In-Reply-To: <348821.patch.a97965860486@nixpkgs.nixlore.dev>
References: <348821@nixpkgs.nixlore.dev> <348821.patch.a97965860486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348821#discussion_r1807073666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +        cp -R . $out/Applications/msedgedriver
> +
> +        runHook postInstall
> +      '';
> +
> +  meta = {
> +    homepage = "https://developer.microsoft.com/en-us/microsoft-edge/tools/webdriver";
> +    description = "A WebDriver implementation that controls an Edge browser running on the local machine";

```suggestion
    description = "WebDriver implementation that controls an Edge browser running on the local machine";
```
