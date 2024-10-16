From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-graph: init at 0.7.0, add maintainer rksm
Date: Wed, 16 Oct 2024 14:04:30 +0000
Message-ID: <348297.rc1803179639@nixpkgs.nixlore.dev>
In-Reply-To: <348297.patch.933ccc51f4a5@nixpkgs.nixlore.dev>
References: <348297@nixpkgs.nixlore.dev> <348297.patch.933ccc51f4a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348297#discussion_r1803179639
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18250,6 +18250,12 @@
>      githubId = 82817;
>      name = "Robert Kreuzer";
>    };
> +  rksm = {

The maintainers list change should be in a separate commit, with a message like `maintainers: add rksm`
