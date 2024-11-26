From: "Parth" <Parth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lockbook: init at 0.9.15
Date: Tue, 26 Nov 2024 18:41:05 +0000
Message-ID: <358794.rc1859067796@nixpkgs.nixlore.dev>
In-Reply-To: <358794.rc1856807123@nixpkgs.nixlore.dev>
References: <358794@nixpkgs.nixlore.dev> <358794.rc1856807123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358794#discussion_r1859067796
X-GitHub-Login: Parth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lockbook/package.nix b/pkgs/by-name/lo/lockbook/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    mkdir -p $out/share/bash-completion/completions
> +    mkdir -p $out/share/zsh/site-functions
> +    mkdir -p $out/share/fish/vendor_completions.d
> +
> +    # Generate the completion scripts
> +    $out/bin/lockbook completions bash > $out/share/bash-completion/completions/lockbook
> +    $out/bin/lockbook completions zsh > $out/share/zsh/site-functions/_lockbook
> +    $out/bin/lockbook completions fish > $out/share/fish/vendor_completions.d/lockbook.fish

✅ 5a073b503d813580ee4ddf26beff5766db2656e2
