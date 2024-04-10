From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keydb: init at 6.3.4
Date: Wed, 10 Apr 2024 06:05:50 +0000
Message-ID: <301804.rc1558894035@nixpkgs.nixlore.dev>
In-Reply-To: <301804.patch.b3642388fe18@nixpkgs.nixlore.dev>
References: <301804@nixpkgs.nixlore.dev> <301804.patch.b3642388fe18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301804#discussion_r1558894035
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keydb/package.nix b/pkgs/by-name/ke/keydb/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "keydb";
> +  version = "6.3.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "snapchat";
> +    repo = pname;

```suggestion
    repo = "keydb";
```
