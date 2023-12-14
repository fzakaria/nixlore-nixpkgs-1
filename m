From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dependabot-cli: init at 1.39.0
Date: Thu, 14 Dec 2023 13:05:27 +0000
Message-ID: <266171.rc1426694715@nixpkgs.nixlore.dev>
In-Reply-To: <266171.patch.7381932087cb@nixpkgs.nixlore.dev>
References: <266171@nixpkgs.nixlore.dev> <266171.patch.7381932087cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266171#discussion_r1426694715
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dependabot-cli/package.nix b/pkgs/by-name/de/dependabot-cli/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +buildGoModule {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "dependabot";
> +    repo = "cli";
> +    rev = "v${version}";
> +    sha256 = "sha256-QuhgFWF97B72KTX/QKSXNl/4RDAKUMDga7vLYiZw4SM=";

```suggestion
    hash = "sha256-QuhgFWF97B72KTX/QKSXNl/4RDAKUMDga7vLYiZw4SM=";
```
