From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geteduroam-cli: init at 0.4
Date: Tue, 21 Jan 2025 10:17:11 +0000
Message-ID: <374524.rc1923445002@nixpkgs.nixlore.dev>
In-Reply-To: <374524.patch.8b1087a72a90@nixpkgs.nixlore.dev>
References: <374524@nixpkgs.nixlore.dev> <374524.patch.8b1087a72a90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374524#discussion_r1923445002
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geteduroam-cli/package.nix b/pkgs/by-name/ge/geteduroam-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +buildGoModule rec {
> +  pname = "geteduroam-cli";
> +  version = "0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "geteduroam";
> +    repo = "linux-app";
> +    tagg = version;

```suggestion
    tag = version;
```
