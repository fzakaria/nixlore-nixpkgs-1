From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmate: init at 0.3.1
Date: Tue, 17 Jun 2025 10:10:45 +0000
Message-ID: <417473.rc2151882117@nixpkgs.nixlore.dev>
In-Reply-To: <417473.r2935034656@nixpkgs.nixlore.dev>
References: <417473@nixpkgs.nixlore.dev> <417473.r2935034656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417473#discussion_r2151882117
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziina/package.nix b/pkgs/by-name/zi/ziina/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule rec {
> +  pname = "ziina";
> +  version = "0.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ziinaio";
> +    repo = "ziina";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
