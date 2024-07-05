From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.2.8 -> 1.4.0
Date: Fri, 05 Jul 2024 10:38:55 +0000
Message-ID: <324323.rc1666650428@nixpkgs.nixlore.dev>
In-Reply-To: <324323.patch.bf3af291600e@nixpkgs.nixlore.dev>
References: <324323@nixpkgs.nixlore.dev> <324323.patch.bf3af291600e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324323#discussion_r1666650428
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
> @@ -82,7 +82,6 @@ python.pkgs.buildPythonApplication rec {
>    nativeCheckInputs = with python.pkgs; [
>      e2fsprogs
>      py
> -    python-dateutil

How did you learn about this input being unneeded?
