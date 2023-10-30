From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pterm: init at 6.0.4
Date: Mon, 30 Oct 2023 03:23:54 +0000
Message-ID: <264288.rc1375628947@nixpkgs.nixlore.dev>
In-Reply-To: <264288.rc1375612895@nixpkgs.nixlore.dev>
References: <264288@nixpkgs.nixlore.dev> <264288.rc1375612895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264288#discussion_r1375628947
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/pterm/package.nix b/pkgs/by-name/pt/pterm/package.nix
> @@ -0,0 +1,44 @@
> +{ lib
> +, gcc11Stdenv
> +, fetchurl
> +, libsndfile
> +, wxGTK31

I could have sworn it didnt like 3.2 but its building for me no problem now :shipit:
