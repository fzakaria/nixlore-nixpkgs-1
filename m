From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-history: drop
Date: Thu, 24 Apr 2025 06:18:03 +0000
Message-ID: <399466.rc2057624828@nixpkgs.nixlore.dev>
In-Reply-To: <399466.rc2051441727@nixpkgs.nixlore.dev>
References: <399466@nixpkgs.nixlore.dev> <399466.rc2051441727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399466#discussion_r2057624828
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1918,6 +1918,7 @@ mapAliases {
>    zinc = zincsearch; # Added 2023-05-28
>    zk-shell = throw "zk-shell has been removed as it was broken and unmaintained"; # Added 2024-08-10
>    zkg = throw "'zkg' has been replaced by 'zeek'";
> +  zsh-history = throw "'zsh-history' has been removed as it was unmaintained"; # Added 2025-04-17

they can be squash merged by committers. it doesnt need to be squashed in my branch
