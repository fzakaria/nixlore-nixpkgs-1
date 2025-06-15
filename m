From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel: fix update script
Date: Sun, 15 Jun 2025 15:09:00 +0000
Message-ID: <416942.rc2148241523@nixpkgs.nixlore.dev>
In-Reply-To: <416942.patch.4d81e28f3ac5@nixpkgs.nixlore.dev>
References: <416942@nixpkgs.nixlore.dev> <416942.patch.4d81e28f3ac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416942#discussion_r2148241523
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
> @@ -10,27 +10,27 @@
>    openssl,
>    sqlite,
>    zlib,
> -
>    unstableGitUpdater,
>    writeShellScript,
>    yq,
> -

Those two are unrelated formatting changes
