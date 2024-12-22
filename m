From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.easee: init at 0.9.67
Date: Sun, 22 Dec 2024 18:47:07 +0000
Message-ID: <367381.rc1895023097@nixpkgs.nixlore.dev>
In-Reply-To: <367381.rc1894956072@nixpkgs.nixlore.dev>
References: <367381@nixpkgs.nixlore.dev> <367381.rc1894956072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367381#discussion_r1895023097
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/easee/package.nix b/pkgs/servers/home-assistant/custom-components/easee/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-psRr3cJ/sK/Z0dgB27GbW0qAHH2vJt+TdxqDB+Zhkc0=";
> +  };
> +
> +  dependencies = [
> +    pyeasee
> +  ];
> +
> +  dontBuild = true;

I only tested this against 24.11, where this was required, thanks for pointing it out!
