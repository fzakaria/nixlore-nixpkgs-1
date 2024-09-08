From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] friture: 0.49-unstable-2024-06-02 -> 0.51
Date: Sun, 08 Sep 2024 16:22:20 +0000
Message-ID: <339037.rc1749284599@nixpkgs.nixlore.dev>
In-Reply-To: <339037.patch.142b9489e1cc@nixpkgs.nixlore.dev>
References: <339037@nixpkgs.nixlore.dev> <339037.patch.142b9489e1cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339037#discussion_r1749284599
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/friture/package.nix b/pkgs/by-name/fr/friture/package.nix
> @@ -7,20 +7,18 @@
> [...]
>    pname = "friture";
> -  version = "0.49-unstable-2024-06-02";
> +  version = "0.51";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "tlecomte";
>      repo = pname;

Remove `pname`, use a string literal.
