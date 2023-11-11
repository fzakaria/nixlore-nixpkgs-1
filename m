From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-cosmic: init at unstable-2023-12-07
Date: Sat, 11 Nov 2023 00:13:02 +0000
Message-ID: <266697.rc1390052920@nixpkgs.nixlore.dev>
In-Reply-To: <266697.rc1390020322@nixpkgs.nixlore.dev>
References: <266697@nixpkgs.nixlore.dev> <266697.rc1390020322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266697#discussion_r1390052920
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "smithay-client-toolkit-0.17.0" = "sha256-4CIssnGExC0w00voCrq7W6EJp2o0ndqgMvWuwBZITtw=";
> +      "cosmic-protocols-0.1.0" = "sha256-MB/xdIYwvOTzvZFIKcPmccZFAgSdOvLmnndl10wj9BE=";
> +      "ashpd-0.6.0" = "sha256-g1JvpdCTKpUjQHz+Hn0Zp8Ou5gJdBqYwQlkBo0xgXAU=";
> +      "libspa-0.7.2" = "sha256-n8MYJuWMH1fcWS91eI2ErdEYMcda6D8Cxo5egKX/qB4=";
> +    };
> +  };

@jonringer This is not possible when the Cargo.lock contains git dependencies.
