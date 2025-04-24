From: "sephalon" <sephalon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.benqprojector: init at 0.1.3
Date: Thu, 24 Apr 2025 17:31:44 +0000
Message-ID: <400094.rc2058928372@nixpkgs.nixlore.dev>
In-Reply-To: <400094.rc2058769659@nixpkgs.nixlore.dev>
References: <400094@nixpkgs.nixlore.dev> <400094.rc2058769659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400094#discussion_r2058928372
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/benqprojector/package.nix b/pkgs/servers/home-assistant/custom-components/benqprojector/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    tag = version;
> +    hash = "sha256-iAFmXL10QqudECsS9u9w7KBETzu9aWCg1EBbFR1ff+o=";
> +  };
> +
> +  dependencies = [ benqprojector ];
> +
> +  dontBuild = true;
> +

Removed. I copied this from another `package.nix`; unfortunately commit 86fff9e3bf8f07f563468853c55e02a672ad43dd did not remove `dontBuild = true` from all affected packages.
