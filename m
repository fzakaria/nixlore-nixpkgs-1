From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] repak: init at 0.2.2
Date: Tue, 03 Sep 2024 04:04:17 +0000
Message-ID: <338242.rc1741398588@nixpkgs.nixlore.dev>
In-Reply-To: <338242.patch.b3ee3dcf43b0@nixpkgs.nixlore.dev>
References: <338242@nixpkgs.nixlore.dev> <338242.patch.b3ee3dcf43b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338242#discussion_r1741398588
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/repak/package.nix b/pkgs/by-name/re/repak/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "repak";
> +  version = "0.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "trumank";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
