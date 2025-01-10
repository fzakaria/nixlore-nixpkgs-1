From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Fri, 10 Jan 2025 12:36:12 +0000
Message-ID: <361759.rc1910320569@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1910199031@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1910199031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1910320569
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,94 @@
> [...]
> +    else if lib.isList v then
> +      lib.concatStringsSep "," v
> +    else
> +      toString v;
> +
> +  configContent = lib.concatStringsSep "\n" (
> +    [
> +      "# Server configuration"

I know all that.
But I don't see the problem with what I added.
It makes the file more readable.
Do you have a policy that states that any generated file should not have a specific treatment for better readability.
Please know that I am open to discussion on the subject and to the good practices you have on nixos.
But it is also important to me to make this accessible to as many people as possible.
