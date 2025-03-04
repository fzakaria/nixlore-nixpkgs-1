From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningstream: init at 0.4.3
Date: Tue, 04 Mar 2025 07:17:33 +0000
Message-ID: <385065.rc1978761850@nixpkgs.nixlore.dev>
In-Reply-To: <385065.rc1977514987@nixpkgs.nixlore.dev>
References: <385065@nixpkgs.nixlore.dev> <385065.rc1977514987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385065#discussion_r1978761850
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightningstream/package.nix b/pkgs/by-name/li/lightningstream/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "version";
> +
> +  # Dummy config file is currently required to generate completions. This may be fixed
> +  # upstream; see https://github.com/PowerDNS/lightningstream/issues/85
> +  postInstall = ''

Good to know, thanks for bringing this up @xokdvium.
I'll mark this comment as resolved then :)
