From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-applet-sysinfo: init at 0-unstable-2025-07-05
Date: Sat, 16 Aug 2025 00:40:10 +0000
Message-ID: <422047.rc2280070527@nixpkgs.nixlore.dev>
In-Reply-To: <422047.patch.d3b1861acd8a@nixpkgs.nixlore.dev>
References: <422047@nixpkgs.nixlore.dev> <422047.patch.d3b1861acd8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422047#discussion_r2280070527
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix b/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cosmic-utils";
> +    repo = "cosmic-ext-applet-sysinfo";
> +    rev = "3e53828b33084bab26a8ff9c177754e435aef711";
> +    hash = "sha256-3Ih/5uS1vDhwjr5YGXd3AaROFngEqcRzuJxdUKi1qz8=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```
no need
