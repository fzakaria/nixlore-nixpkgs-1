From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.homematicip_local: init at 1.58.0
Date: Sat, 23 Mar 2024 21:47:27 +0000
Message-ID: <298445.rc1536697133@nixpkgs.nixlore.dev>
In-Reply-To: <298445.patch.f4c60c3711eb@nixpkgs.nixlore.dev>
References: <298445@nixpkgs.nixlore.dev> <298445.patch.f4c60c3711eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298445#discussion_r1536697133
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/default.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-ianM29eF2MN2THS3CTg4tBkd+8pV/m1fg8VvMDhhadg=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    hahomematic
> +  ];
> +
> +  #dontBuild = true;

yay? nay?
