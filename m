From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Wed, 30 Oct 2024 19:43:51 +0000
Message-ID: <352300.rc1823278749@nixpkgs.nixlore.dev>
In-Reply-To: <352300.rc1823269237@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.rc1823269237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1823278749
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
> @@ -0,0 +1,114 @@
> [...]
> +  cfg = config.services.scx;
> +in
> +{
> +  options.services.scx = {
> +    enable = lib.mkEnableOption null // {
> +      description = ''
> +        Whether to enable SCX service, a scheduler daemon with a wide variety of
> +        scheduling algorithms to improve system performance.

Will remove it, thanks.
