From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencloud-desktop-shell-integration-dolphin: init at 1.0
Date: Thu, 08 May 2025 02:16:23 +0000
Message-ID: <404890.rc2078777516@nixpkgs.nixlore.dev>
In-Reply-To: <404890.patch.b6a57d861fbf@nixpkgs.nixlore.dev>
References: <404890@nixpkgs.nixlore.dev> <404890.patch.b6a57d861fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404890#discussion_r2078777516
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop-shell-integration-dolphin/package.nix b/pkgs/by-name/op/opencloud-desktop-shell-integration-dolphin/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "opencloud-desktop-shell-integration-dolphin";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "opencloud-eu";
> +    repo = "desktop-shell-integration-dolphin";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
