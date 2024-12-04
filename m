From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nushellPlugins.hcl: init at 0.100.0
Date: Wed, 04 Dec 2024 16:15:12 +0000
Message-ID: <358184.rc1869875974@nixpkgs.nixlore.dev>
In-Reply-To: <358184.r2479242125@nixpkgs.nixlore.dev>
References: <358184@nixpkgs.nixlore.dev> <358184.r2479242125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358184#discussion_r1869875974
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/hcl.nix b/pkgs/shells/nushell/plugins/hcl.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "nu_plugin_hcl";
> +  version = "0.100.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "yethal";
> +    repo = pname;

```suggestion
    repo = "nu_plugin_hcl";
```
