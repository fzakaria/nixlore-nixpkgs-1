From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfga: init at 1.5.3
Date: Fri, 10 May 2024 09:00:25 +0000
Message-ID: <310534.rc1596487399@nixpkgs.nixlore.dev>
In-Reply-To: <310534.rc1596479460@nixpkgs.nixlore.dev>
References: <310534@nixpkgs.nixlore.dev> <310534.rc1596479460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310534#discussion_r1596487399
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    mkdir $completions_dir
> +    $out/bin/openfga completion bash > $completions_dir/openfga.bash
> +    $out/bin/openfga completion zsh > $completions_dir/_openfga.zsh
> +    $out/bin/openfga completion fish > $completions_dir/openfga.fish
> +    installShellCompletion $completions_dir/*
> +  '';
> +
> +  meta = {

Good catch, I added it
