From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] landrun: init at 0.1.15
Date: Wed, 09 Apr 2025 07:58:45 +0000
Message-ID: <392730.rc2034727889@nixpkgs.nixlore.dev>
In-Reply-To: <392730.patch.23be8883f4bc@nixpkgs.nixlore.dev>
References: <392730@nixpkgs.nixlore.dev> <392730.patch.23be8883f4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392730#discussion_r2034727889
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/landrun/package.nix b/pkgs/by-name/la/landrun/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +buildGoModule rec {
> +  pname = "landrun";
> +  version = "0.1.15";
> +
> +  src = fetchFromGitHub {
> +    owner = "Zouuup";
> +    repo = "landrun";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
