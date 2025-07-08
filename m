From: "hmajid2301" <hmajid2301@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaf: add shell completions
Date: Tue, 08 Jul 2025 19:27:58 +0000
Message-ID: <423556.rc2193291955@nixpkgs.nixlore.dev>
In-Reply-To: <423556.rc2193215228@nixpkgs.nixlore.dev>
References: <423556@nixpkgs.nixlore.dev> <423556.rc2193215228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423556#discussion_r2193291955
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaf/package.nix b/pkgs/by-name/ka/kaf/package.nix
> @@ -20,6 +20,13 @@ buildGoModule rec {
>    # Many tests require a running Kafka instance
>    doCheck = false;
>  
> +  postInstall = ''

like that?
