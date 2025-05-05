From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-stree: drop
Date: Mon, 05 May 2025 08:21:45 +0000
Message-ID: <404292.rc2073033581@nixpkgs.nixlore.dev>
In-Reply-To: <404292.rc2073020432@nixpkgs.nixlore.dev>
References: <404292@nixpkgs.nixlore.dev> <404292.rc2073020432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404292#discussion_r2073033581
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -727,6 +727,7 @@ mapAliases {
>    ''; # Added 2024-10-12
>    git-backup = throw "git-backup has been removed, as it has been abandoned upstream. Consider using git-backup-go instead.";
>    git-credential-1password = throw "'git-credential-1password' has been removed, as the upstream project is deleted."; # Added 2024-05-20
> +  git-stree = throw "'git-stree' has been deprecated by upstream. Consider using the recommended replacement 'git-subrepo' instead"; # Added 2025-05-05

True. I went with the latter suggestion, but reworded it slightly.
