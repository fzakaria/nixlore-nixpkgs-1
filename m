From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.daikin_onecta: init at 4.2.2
Date: Sun, 22 Dec 2024 18:47:14 +0000
Message-ID: <367349.rc1895023134@nixpkgs.nixlore.dev>
In-Reply-To: <367349.rc1894988635@nixpkgs.nixlore.dev>
References: <367349@nixpkgs.nixlore.dev> <367349.rc1894988635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367349#discussion_r1895023134
X-GitHub-Login: D4ndellion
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

I only tested this against 24.11, where this was required, thanks for pointing it out!
