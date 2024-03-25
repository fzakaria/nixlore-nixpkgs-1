From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bt-migrate: init at 0-unstable-2023-08-17
Date: Mon, 25 Mar 2024 14:39:44 +0000
Message-ID: <293588.rc1537705103@nixpkgs.nixlore.dev>
In-Reply-To: <293588.patch.771fc3eea5ef@nixpkgs.nixlore.dev>
References: <293588@nixpkgs.nixlore.dev> <293588.patch.771fc3eea5ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293588#discussion_r1537705103
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/bt-migrate/package.nix b/pkgs/by-name/bt/bt-migrate/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Torrent state migration tool";
> +    homepage = "https://github.com/mikedld/bt-migrate";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ ambroisie ];
> +    mainProgram = "BtMigrate";

Set meta.platforms
