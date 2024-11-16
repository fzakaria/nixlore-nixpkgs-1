From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] annotator: 1.2.1 -> 2.0.0
Date: Sat, 16 Nov 2024 09:48:12 +0000
Message-ID: <356293.rc1844947214@nixpkgs.nixlore.dev>
In-Reply-To: <356293.rc1844845643@nixpkgs.nixlore.dev>
References: <356293@nixpkgs.nixlore.dev> <356293.rc1844845643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356293#discussion_r1844947214
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/annotator/package.nix b/pkgs/by-name/an/annotator/package.nix
> @@ -1,27 +1,29 @@
> [...]
>      owner = "phase1geo";
>      repo = "annotator";
>      rev = version;
> -    hash = "sha256-VHvznkGvrE8o9qq+ijrIStSavq46dS8BqclWEWZ8mG8=";
> +    hash = "sha256-mv3fMlYB4XcAWI6O6wN8ujNRDLZlX3ef/gKdOMYEHq0=";
>    };
>  
>    nativeBuildInputs = [

Add `gtk3` to `buildInputs`
