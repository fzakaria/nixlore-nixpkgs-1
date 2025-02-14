From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usacloud: init at 1.14.1
Date: Fri, 14 Feb 2025 22:43:31 +0000
Message-ID: <382054.rc1956797363@nixpkgs.nixlore.dev>
In-Reply-To: <382054.patch.7ef96705d3a6@nixpkgs.nixlore.dev>
References: <382054@nixpkgs.nixlore.dev> <382054.patch.7ef96705d3a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382054#discussion_r1956797363
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usacloud/package.nix b/pkgs/by-name/us/usacloud/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  meta = {
> +    description = "CLI client for the Sakura Cloud";
> +    homepage = "https://github.com/sacloud/usacloud";

```suggestion
    homepage = "https://github.com/sacloud/usacloud";
    changelog = "https://github.com/sacloud/usacloud/releases/tag/v${version}/CHANGELOG.md"
```
