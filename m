From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebuilderd: init at 0.22.1
Date: Thu, 27 Feb 2025 17:52:15 +0000
Message-ID: <343334.rc1974080096@nixpkgs.nixlore.dev>
In-Reply-To: <343334.rc1827063360@nixpkgs.nixlore.dev>
References: <343334@nixpkgs.nixlore.dev> <343334.rc1827063360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343334#discussion_r1974080096
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rebuilderd/package.nix b/pkgs/by-name/re/rebuilderd/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    # install config files
> +    install -Dm 644 -t "$out/etc" contrib/confs/rebuilderd-sync.conf
> +    install -Dm 640 -t "$out/etc" contrib/confs/rebuilderd-worker.conf contrib/confs/rebuilderd.conf
> +
> +    # install rebuilder scripts
> +    install -Dm 755 -t "$out/usr/libexec/rebuilderd" worker/rebuilder-*.sh
> +
> +    installManPage contrib/docs/rebuilderd.1

I removed that part, can't seem to figure out what was wrong.
