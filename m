From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.2.8 -> 1.4.0
Date: Wed, 03 Jul 2024 12:08:20 +0000
Message-ID: <324323.rc1664085469@nixpkgs.nixlore.dev>
In-Reply-To: <324323.patch.bf3af291600e@nixpkgs.nixlore.dev>
References: <324323@nixpkgs.nixlore.dev> <324323.patch.bf3af291600e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324323#discussion_r1664085469
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
> @@ -3,6 +3,7 @@
>  , acl
>  , e2fsprogs
>  , fetchFromGitHub
> +, fetchPypi

Unused addition.
