From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmc-cli: init at 1.1.2
Date: Fri, 04 Jul 2025 09:36:28 +0000
Message-ID: <422351.rc2184869259@nixpkgs.nixlore.dev>
In-Reply-To: <422351.patch.903e696f0796@nixpkgs.nixlore.dev>
References: <422351@nixpkgs.nixlore.dev> <422351.patch.903e696f0796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422351#discussion_r2184869259
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmc-cli/package.nix b/pkgs/by-name/tm/tmc-cli/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    export HOME=$(mktemp -d)
> +
> +    runHook postConfigure
> +  '';
> +
> +  meta = {
> +    description = "CLI for using the TestMyCode programming assignment evaluator";
> +    homepage = "https://github.com/rage/tmc-cli-rust";

Also a useful addition:
```suggestion
    homepage = "https://github.com/rage/tmc-cli-rust";
    changelog = "https://github.com/rage/tmc-cli-rust/releases/tag/v${finalAttrs.version}";
```
