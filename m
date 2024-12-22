From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.daikin_onecta: init at 4.2.2
Date: Sun, 22 Dec 2024 16:34:48 +0000
Message-ID: <367349.rc1894988635@nixpkgs.nixlore.dev>
In-Reply-To: <367349.patch.edb4af37d9ea@nixpkgs.nixlore.dev>
References: <367349@nixpkgs.nixlore.dev> <367349.patch.edb4af37d9ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367349#discussion_r1894988635
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/daikin_onecta/package.nix b/pkgs/servers/home-assistant/custom-components/daikin_onecta/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jwillemsen";
> +    repo = "daikin_onecta";
> +    tag = "v${version}";
> +    hash = "sha256-kjFBy+Nq9aQSsmvzWT2Wy/BwMpyd8GdgSXIrp44cMnA=";
> +  };
> +
> +  dontBuild = true;

The builder defaults to `true`.

```suggestion
```
