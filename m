From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-nova: init at 1.2.0
Date: Sat, 01 Jun 2024 16:48:17 +0000
Message-ID: <316457.rc1623249942@nixpkgs.nixlore.dev>
In-Reply-To: <316457.patch.d962083c37d0@nixpkgs.nixlore.dev>
References: <316457@nixpkgs.nixlore.dev> <316457.patch.d962083c37d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316457#discussion_r1623249942
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15197,6 +15197,12 @@
> [...]
>      name = "Ning Zhang";
>    };
> +  o0th = {
> +    email = "o0th@pm.me";
> +    name = "Sabato Luca Guadagno";
> +    github = "o0th";
> +    githubId = 22490354;
> +  };

I forgot to mention that this needs to be a separate commit: `maintainers: add <handle>`
