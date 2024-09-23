From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easytier: init at 1.2.3
Date: Mon, 23 Sep 2024 03:42:49 +0000
Message-ID: <339616.rc1770744727@nixpkgs.nixlore.dev>
In-Reply-To: <339616.patch.c65e2f7d280c@nixpkgs.nixlore.dev>
References: <339616@nixpkgs.nixlore.dev> <339616.patch.c65e2f7d280c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339616#discussion_r1770744727
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "easytier";
> +  version = "1.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "EasyTier";
> +    repo = "EasyTier";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
