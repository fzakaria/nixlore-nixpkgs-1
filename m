From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcurl: init at 2024.07.10
Date: Tue, 09 Jul 2024 13:22:25 +0000
Message-ID: <325779.rc1670524094@nixpkgs.nixlore.dev>
In-Reply-To: <325779.patch.206d68e865a6@nixpkgs.nixlore.dev>
References: <325779@nixpkgs.nixlore.dev> <325779.patch.206d68e865a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325779#discussion_r1670524094
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcurl/package.nix b/pkgs/by-name/wc/wcurl/package.nix
> @@ -0,0 +1,42 @@
> +{ stdenv

Maybe use the newer nixpkgs formatting style, not a requirement but would be nice
