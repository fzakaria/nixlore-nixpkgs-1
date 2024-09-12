From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instant-scala: init at 0.1.0
Date: Thu, 12 Sep 2024 22:56:28 +0000
Message-ID: <337451.rc1757688485@nixpkgs.nixlore.dev>
In-Reply-To: <337451.patch.914c72c5e850@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev> <337451.patch.914c72c5e850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451#discussion_r1757688485
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/instant-scala/package.nix b/pkgs/by-name/in/instant-scala/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "instant-scala";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jatcwang";
> +    repo = "instant-scala";
> +    rev = "/refs/tags/v${finalAttrs.version}";

```suggestion
    rev = "refs/tags/v${finalAttrs.version}";
```
