From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add home-assistant custom component rct-power
Date: Sun, 11 May 2025 22:43:16 +0000
Message-ID: <405715.rc2083640011@nixpkgs.nixlore.dev>
In-Reply-To: <405715.patch.98e026135c22@nixpkgs.nixlore.dev>
References: <405715@nixpkgs.nixlore.dev> <405715.patch.98e026135c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405715#discussion_r2083640011
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/rct_power/package.nix b/pkgs/servers/home-assistant/custom-components/rct_power/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  owner = "weltenwort";
> +  domain = "rct_power";
> +  version = "v0.14.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "weltenwort";
> +    repo = "home-assistant-rct-power-integration";
> +    rev = "refs/tags/${version}";

```suggestion
    tag = version;
```
