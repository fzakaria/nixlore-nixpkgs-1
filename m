From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Install shell completions
Date: Thu, 09 Nov 2023 10:26:46 +0000
Message-ID: <262232.rc1387800416@nixpkgs.nixlore.dev>
In-Reply-To: <262232.rc1366896341@nixpkgs.nixlore.dev>
References: <262232@nixpkgs.nixlore.dev> <262232.rc1366896341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262232#discussion_r1387800416
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/babashka/wrapped.nix b/pkgs/development/interpreters/babashka/wrapped.nix
> @@ -37,6 +38,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>          --set-default DEPS_CLJ_TOOLS_DIR $out/clojure_tools \
>          --set-default JAVA_HOME ${jdkBabashka}
>  
> +      installShellCompletion --cmd bb --bash ${./completions/bb.bash}
> +      installShellCompletion --cmd bb --zsh ${./completions/bb.zsh}
> +      installShellCompletion --cmd bb --fish ${./completions/bb.fish}

Can you please squash your commits?
