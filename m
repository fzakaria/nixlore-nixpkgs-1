From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Wed, 30 Oct 2024 10:03:37 +0000
Message-ID: <345140.rc1822267257@nixpkgs.nixlore.dev>
In-Reply-To: <345140.patch.2b295f648dfd@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev> <345140.patch.2b295f648dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#discussion_r1822267257
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  pname = "positron-bin";
> +  version = "2024.11.0-116";
> +in
> +stdenv.mkDerivation {
> +  inherit version pname;
> +
> +  src =
> +    if (stdenv.isDarwin) then

```suggestion
    if stdenv.isDarwin then
```
