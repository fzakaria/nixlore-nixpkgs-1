From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.autoAddX: Deprecate
Date: Tue, 09 Apr 2024 13:55:03 +0000
Message-ID: <300321.rc1557673406@nixpkgs.nixlore.dev>
In-Reply-To: <300321.rc1557418288@nixpkgs.nixlore.dev>
References: <300321@nixpkgs.nixlore.dev> <300321.rc1557418288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300321#discussion_r1557673406
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
> @@ -1,10 +1,5 @@
>  final: _: {
> -  # TODO:

Forgot it was part of the refactor. I'll include it
