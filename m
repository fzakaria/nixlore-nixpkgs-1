From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sun, 13 Apr 2025 11:22:32 +0000
Message-ID: <262427.rc2041102887@nixpkgs.nixlore.dev>
In-Reply-To: <262427.patch.30f32e9dd2b4@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.patch.30f32e9dd2b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2041102887
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +}:
> +
> +let
> +  version = "4.71.2";
> +  src = fetchFromGitHub {
> +    owner = "homebridge";
> +    repo = "homebridge-config-ui-x";
> +    rev = "v${version}";

Use `tag` instead (this also goes for the homebridge package):

```suggestion
    tag = "v${version}";
```
