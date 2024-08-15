From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-cli: fix shell completions
Date: Thu, 15 Aug 2024 12:25:48 +0000
Message-ID: <330976.rc1718331693@nixpkgs.nixlore.dev>
In-Reply-To: <330976.rc1718006363@nixpkgs.nixlore.dev>
References: <330976@nixpkgs.nixlore.dev> <330976.rc1718006363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330976#discussion_r1718331693
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/cli.nix b/pkgs/servers/home-assistant/cli.nix
> @@ -34,31 +36,28 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -  # $ source <(_HASS_CLI_COMPLETE=zsh_source hass-cli)  # for zsh
> -  # $ eval (_HASS_CLI_COMPLETE=fish_source hass-cli)    # for fish
> -  #postInstall = ''
> -  #  mkdir -p "$out/share/bash-completion/completions" "$out/share/zsh/site-functions"
> -  #  $out/bin/hass-cli completion bash > "$out/share/bash-completion/completions/hass-cli"
> -  #  $out/bin/hass-cli completion zsh > "$out/share/zsh/site-functions/_hass-cli"
> -  #'';
> +  postInstall = ''

Done.
