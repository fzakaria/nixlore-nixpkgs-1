From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] angular-language-server: init at 18.2.0
Date: Fri, 18 Oct 2024 11:56:41 +0000
Message-ID: <349521.rc1806375732@nixpkgs.nixlore.dev>
In-Reply-To: <349521.patch.b1a395d84f0e@nixpkgs.nixlore.dev>
References: <349521@nixpkgs.nixlore.dev> <349521.patch.b1a395d84f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349521#discussion_r1806375732
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "angular-language-server";
> +  version = "18.2.0";
> +  src = fetchFromGitHub {
> +    owner = "angular";
> +    repo = "vscode-ng-language-service";
> +    rev = "v${finalAttrs.version}";

```suggestion
    rev = "refs/tags/v${finalAttrs.version}";
```
