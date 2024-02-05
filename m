From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.emporia_vue: init at 0.8.3
Date: Mon, 05 Feb 2024 18:15:00 +0000
Message-ID: <285927.rc1478687995@nixpkgs.nixlore.dev>
In-Reply-To: <285927.patch.57b638490339@nixpkgs.nixlore.dev>
References: <285927@nixpkgs.nixlore.dev> <285927.patch.57b638490339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285927#discussion_r1478687995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/emporia_vue/default.nix b/pkgs/servers/home-assistant/custom-components/emporia_vue/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-lSxYg4nradJQVNBc6LMp4EHsXFM30AKf3ynqjznP2Lo=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pyemvue
> +  ];
> +
> +  # The latest version of pyemvue on pypi.org is 0.18.0. But ha-emporia-vue

We don't need such a big comment, we do this all the time
