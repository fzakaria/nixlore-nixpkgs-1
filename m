From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cxt: init at 0.1.0
Date: Sat, 05 Jul 2025 21:24:06 +0000
Message-ID: <422547.rc2187752539@nixpkgs.nixlore.dev>
In-Reply-To: <422547.patch.2971867d20e0@nixpkgs.nixlore.dev>
References: <422547@nixpkgs.nixlore.dev> <422547.patch.2971867d20e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422547#discussion_r2187752539
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cx/cxt/package.nix b/pkgs/by-name/cx/cxt/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "cxt";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "vaibhav-mattoo";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "ubqM485fPSb/sGfsdq3Yzg0nFduaV7WcWjlBeExutFw=";

```suggestion
    repo = "cxt";
    tag = "v${version}";
    hash = "";
```
