From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Sun, 12 Oct 2025 16:18:37 +0000
Message-ID: <380731.rc2424497627@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc2424220951@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc2424220951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2424497627
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,114 @@
> [...]
> +      description = ''
> +        Extra packages to add to beszel path (such as nvidia-smi or rocm-smi).
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.beszel-agent = {

That would be where you give the agent the key from the hub, but I was looking for where to get the key from the hub in the first place. Think I found it though :)
