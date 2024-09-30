From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shaka-packager: 2.6.1 -> 3.2.0
Date: Mon, 30 Sep 2024 16:41:21 +0000
Message-ID: <301846.rc1781448279@nixpkgs.nixlore.dev>
In-Reply-To: <301846.patch.cf15c2bcb98f@nixpkgs.nixlore.dev>
References: <301846@nixpkgs.nixlore.dev> <301846.patch.cf15c2bcb98f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301846#discussion_r1781448279
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libwebm/package.nix b/pkgs/by-name/li/libwebm/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libwebm";
> +  version = "1.0.0.31";
> +
> +  src = fetchFromGitHub {
> +    owner = "webmproject";
> +    repo = "libwebm";
> +    rev = "libwebm-${finalAttrs.version}";

```suggestion
    rev = "refs/tags/libwebm-${finalAttrs.version}";
```
