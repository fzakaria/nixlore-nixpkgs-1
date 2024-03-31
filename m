From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vunnel: init at 0.21.1
Date: Sun, 31 Mar 2024 09:26:27 +0000
Message-ID: <300197.rc1545587693@nixpkgs.nixlore.dev>
In-Reply-To: <300197.rc1545394287@nixpkgs.nixlore.dev>
References: <300197@nixpkgs.nixlore.dev> <300197.rc1545394287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300197#discussion_r1545587693
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ijson/default.nix b/pkgs/development/python-modules/ijson/default.nix
> @@ -39,5 +45,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/ICRAR/ijson";
>      changelog = "https://github.com/ICRAR/ijson/blob/v${version}/CHANGELOG.md";
>      license = licenses.bsd3;
> +    maintainers = with maintainers; [ ];

You can add yourself to all packages to want to maintain.
