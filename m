From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qmk: add wb32 flash tool
Date: Wed, 18 Oct 2023 14:30:20 +0000
Message-ID: <261182.rc1363993310@nixpkgs.nixlore.dev>
In-Reply-To: <261182.patch.c3528adc2a8b@nixpkgs.nixlore.dev>
References: <261182@nixpkgs.nixlore.dev> <261182.patch.c3528adc2a8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261182#discussion_r1363993310
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wb/wb32-dfu-updater/package.nix b/pkgs/by-name/wb/wb32-dfu-updater/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "wb32-dfu-updater";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "WestberryTech";
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-DKsDVO00JFhR9hIZksFVJLRwC6PF9LCRpf++QywFO2w=";

```suggestion
    hash = "sha256-DKsDVO00JFhR9hIZksFVJLRwC6PF9LCRpf++QywFO2w=";
```
