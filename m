From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] highs: init at 1.6.0
Date: Mon, 11 Dec 2023 11:37:36 +0000
Message-ID: <273289.rc1422342601@nixpkgs.nixlore.dev>
In-Reply-To: <273289.patch.4c7f26920eae@nixpkgs.nixlore.dev>
References: <273289@nixpkgs.nixlore.dev> <273289.patch.4c7f26920eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273289#discussion_r1422342601
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highs/package.nix b/pkgs/by-name/hi/highs/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "highs";
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ERGO-Code";
> +    repo = "HiGHS";
> +    rev = "v${version}";
> +    sha256 = "sha256-Wa5ivUJk0t58FhZD0zy0zxHHj4/p8e9WcxXwu5zenxI=";

```suggestion
    hash = "sha256-Wa5ivUJk0t58FhZD0zy0zxHHj4/p8e9WcxXwu5zenxI=";
```
