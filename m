From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: 0.8.12 -> 0.9.1
Date: Mon, 05 Feb 2024 14:57:41 +0000
Message-ID: <284601.rc1478386963@nixpkgs.nixlore.dev>
In-Reply-To: <284601.rc1468925309@nixpkgs.nixlore.dev>
References: <284601@nixpkgs.nixlore.dev> <284601.rc1468925309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284601#discussion_r1478386963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/vorta/default.nix b/pkgs/applications/backup/vorta/default.nix
> @@ -63,33 +62,28 @@ python3Packages.buildPythonApplication rec {
> [...]
> -    "diff_archives_dict_issue-Users"
> -    "diff_archives-test"
> -    "test_repo_unlink"
> -    "test_repo_add_success"
> -    "test_ssh_dialog"
> -    "test_create"
> -    "test_scheduler_create_backup"
> +    # QObject::connect: No such signal QPlatformNativeInterface::systemTrayWindowChanged(QScreen*)

Maybe it requires a real screen? Did you try xvfb-run?
