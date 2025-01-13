From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homer: init
Date: Mon, 13 Jan 2025 21:07:26 +0000
Message-ID: <368594.rc1913807203@nixpkgs.nixlore.dev>
In-Reply-To: <368594.rc1900999907@nixpkgs.nixlore.dev>
References: <368594@nixpkgs.nixlore.dev> <368594.rc1900999907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368594#discussion_r1913807203
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -437,6 +437,8 @@ in {
>    hedgedoc = handleTest ./hedgedoc.nix {};
>    herbstluftwm = handleTest ./herbstluftwm.nix {};
>    homebox = handleTest ./homebox.nix {};
> +  homer-caddy = handleTest ./homer-caddy.nix {};
> +  homer-nginx = handleTest ./homer-nginx.nix {};

done
