From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: 0.8.12 -> 0.9.1
Date: Tue, 06 Feb 2024 18:27:37 +0000
Message-ID: <284601.rc1480372993@nixpkgs.nixlore.dev>
In-Reply-To: <284601.rc1468925309@nixpkgs.nixlore.dev>
References: <284601@nixpkgs.nixlore.dev> <284601.rc1468925309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284601#discussion_r1480372993
X-GitHub-Login: dotlambda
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

Combining it with dbus-run-session also doesn't fix the error.
