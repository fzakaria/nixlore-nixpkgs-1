From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubeswitch: fix broken package; add nixos module
Date: Tue, 19 Mar 2024 14:25:51 +0000
Message-ID: <288162.rc1530481259@nixpkgs.nixlore.dev>
In-Reply-To: <288162.patch.262222169f97@nixpkgs.nixlore.dev>
References: <288162@nixpkgs.nixlore.dev> <288162.patch.262222169f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288162#discussion_r1530481259
X-GitHub-Login: superherointj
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

```suggestion
        commandName = mkOption {
```
