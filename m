From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] litra: init at 2.3.1
Date: Fri, 23 May 2025 09:05:30 +0000
Message-ID: <408988.rc2104162794@nixpkgs.nixlore.dev>
In-Reply-To: <408988.patch.b716527125c1@nixpkgs.nixlore.dev>
References: <408988@nixpkgs.nixlore.dev> <408988.patch.b716527125c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408988#discussion_r2104162794
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/litra/package.nix b/pkgs/by-name/li/litra/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "litra";
> +  version = "2.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "timrogers";
> +    repo = "litra-rs";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
