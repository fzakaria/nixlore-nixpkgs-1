From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mattermostLatest: init at 10.4.1; mattermost: 9.11.6 -> 9.11.7
Date: Sun, 19 Jan 2025 07:38:00 +0000
Message-ID: <373113.rc1921490926@nixpkgs.nixlore.dev>
In-Reply-To: <373113.patch.3a98e4ee47a0@nixpkgs.nixlore.dev>
References: <373113@nixpkgs.nixlore.dev> <373113.patch.3a98e4ee47a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373113#discussion_r1921490926
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
> @@ -8,21 +8,31 @@
> [...]
> -  # the version regex in passthru.updateScript as well.
> -  version = "9.11.6";
> +  inherit (versionInfo) version;
>  
>    src = fetchFromGitHub {
>      owner = "mattermost";
>      repo = "mattermost";
>      rev = "v${version}";

Can we use tag here?
