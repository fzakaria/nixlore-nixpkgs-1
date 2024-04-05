From: "1nv0k32" <1nv0k32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubeswitch: fix broken package; add nixos module
Date: Fri, 05 Apr 2024 22:20:06 +0000
Message-ID: <288162.rc1554368535@nixpkgs.nixlore.dev>
In-Reply-To: <288162.rc1530481259@nixpkgs.nixlore.dev>
References: <288162@nixpkgs.nixlore.dev> <288162.rc1530481259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288162#discussion_r1554368535
X-GitHub-Login: 1nv0k32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kubeswitch.nix b/nixos/modules/programs/kubeswitch.nix
> @@ -0,0 +1,54 @@
> [...]
> +  cfg = config.programs.kubeswitch;
> +in
> +  {
> +    options = {
> +      programs.kubeswitch = {
> +        enable = mkEnableOption (lib.mdDoc "kubeswitch");
> +
> +        command_name = mkOption {

Done :D
