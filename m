From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Sat, 04 Oct 2025 10:12:19 +0000
Message-ID: <369574.rc2403892539@nixpkgs.nixlore.dev>
In-Reply-To: <369574.patch.ca0dcced4000@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.patch.ca0dcced4000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r2403892539
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder-ui.nix b/nixos/modules/programs/gpu-screen-recorder-ui.nix
> @@ -0,0 +1,46 @@
> [...]
> +  cfg = config.programs.gpu-screen-recorder-ui;
> +  package = cfg.package.override {
> +    inherit (config.security) wrapperDir;
> +  };
> +in
> +{
> +  options = {
> +    programs.gpu-screen-recorder-ui = {

+1 on having this be in `programs.gpu-screen-recorder.ui` or something similar instead of clogging up the namespace.
