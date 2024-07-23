From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Tue, 23 Jul 2024 21:46:40 +0000
Message-ID: <329403.rc1688764282@nixpkgs.nixlore.dev>
In-Reply-To: <329403.patch.2f83bdcfa798@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.patch.2f83bdcfa798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1688764282
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/datalad/default.nix b/pkgs/applications/version-management/datalad/default.nix
> @@ -2,13 +2,13 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "datalad";
> -  version = "1.0.2";
> +  version = "1.1.1";

It's necessary? I think maybe wait this PR https://github.com/NixOS/nixpkgs/pull/329398 or merge with it.
