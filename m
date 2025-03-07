From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 07 Mar 2025 16:06:51 +0000
Message-ID: <380731.rc1985330584@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc1983853921@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc1983853921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1985330584
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,107 @@
> [...]
> +}:
> +let
> +  cfg = config.services.beszel-agent;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ BonusPlay ];
> +
> +  options.services.beszel-agent = {

Amazing! I guess in the future a service option `services.beszel.enable` could enable the agent and hub in one go, if the default options allow it somehow.
But that can be left for a different PR!
You can mark it as resolved :)
