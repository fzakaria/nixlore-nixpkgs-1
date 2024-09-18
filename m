From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pulseview: init module
Date: Wed, 18 Sep 2024 20:53:34 +0000
Message-ID: <342878.rc1765709193@nixpkgs.nixlore.dev>
In-Reply-To: <342878.patch.69ca85cc7bb3@nixpkgs.nixlore.dev>
References: <342878@nixpkgs.nixlore.dev> <342878.patch.69ca85cc7bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342878#discussion_r1765709193
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/pulseview.nix b/nixos/modules/programs/pulseview.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +
> +let
> +  cfg = config.programs.pulseview;
> +in
> +{
> +  options.programs.pulseview = {
> +    enable = lib.mkEnableOption "pulseview, a sigrok GUI.";

mkEnableOption adds a trailing dot, so you can remove the dot here.
