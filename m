From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clock-tui: init at 0.5.0
Date: Tue, 04 Feb 2025 12:50:07 +0000
Message-ID: <379216.rc1941106447@nixpkgs.nixlore.dev>
In-Reply-To: <379216.patch.1529ce7c5c4d@nixpkgs.nixlore.dev>
References: <379216@nixpkgs.nixlore.dev> <379216.patch.1529ce7c5c4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379216#discussion_r1941106447
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clock-tui/package.nix b/pkgs/by-name/cl/clock-tui/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    installShellCompletion --cmd tclock \
> +      --bash <(cat assets/gen/tclock.bash) \
> +      --fish <(cat assets/gen/tclock.fish) \
> +      --zsh <(cat assets/gen/_tclock)
> +  '';
> +
> +  meta = {
> +    description = "A clock app in terminal written in Rust, supports local clock, timer and stopwatch.";

The description should not start with ˋAˋ and should not end with ˋ.ˋ
See https://nixos.org/manual/nixpkgs/stable/#var-meta-description
