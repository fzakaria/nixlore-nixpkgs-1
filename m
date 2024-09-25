From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.{ncclient, sshtunnel,docker}: fix missing dependency after paramiko changes
Date: Wed, 25 Sep 2024 16:13:01 +0000
Message-ID: <344429.rc1775525271@nixpkgs.nixlore.dev>
In-Reply-To: <344429@nixpkgs.nixlore.dev>
References: <344429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344429#discussion_r1775525271
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
> @@ -59,7 +62,7 @@ buildPythonPackage rec {
>      mock
>      pytestCheckHook
>      pytest-relaxed
> -  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);

Why the first change?
