From: "JeremiahSecrist" <JeremiahSecrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castero: disable more tests to fix build
Date: Thu, 08 Aug 2024 00:57:29 +0000
Message-ID: <333055.rc1708273126@nixpkgs.nixlore.dev>
In-Reply-To: <333055.rc1707879571@nixpkgs.nixlore.dev>
References: <333055@nixpkgs.nixlore.dev> <333055.rc1707879571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333055#discussion_r1708273126
X-GitHub-Login: JeremiahSecrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/castero/package.nix b/pkgs/by-name/ca/castero/package.nix
> @@ -39,7 +39,11 @@ python3.pkgs.buildPythonApplication rec {
>      "tests"
>    ];
>  
> -  disabledTests = [ "test_datafile_download" ];
> +  disabledTests = [
> +    "test_datafile_download"
> +    "test_display_get_input_str"
> +    "test_display_y_n"

Thank you so much for your time!
