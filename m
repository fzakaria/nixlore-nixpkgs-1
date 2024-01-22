From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.requests-download: rename from requests_download
Date: Mon, 22 Jan 2024 23:13:29 +0000
Message-ID: <279380.rc1462536276@nixpkgs.nixlore.dev>
In-Reply-To: <279380.rc1462535684@nixpkgs.nixlore.dev>
References: <279380@nixpkgs.nixlore.dev> <279380.rc1462535684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279380#discussion_r1462536276
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -424,15 +424,16 @@ mapAliases ({
> [...]
>    repoze_sphinx_autointerface = repoze-sphinx-autointerface; # added 2023-11-11
>    repoze_who = repoze-who; # added 2023-11-11
> +  requests_download = requests-download; # added 2024-01-07
>    requests_oauthlib = requests-oauthlib; # added 2022-02-12
>    requests_toolbelt = requests-toolbelt; # added 2017-09-26
>    restructuredtext_lint = restructuredtext-lint; # added 2023-11-04
> +  retry_decorator = retry-decorator; # added 2024-01-07
> +  retworkx = rustworkx; # added 2023-05-14

just fixing the alphabetical order.
