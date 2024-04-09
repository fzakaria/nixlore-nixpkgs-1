From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.autoAddX: Deprecate
Date: Tue, 09 Apr 2024 10:40:38 +0000
Message-ID: <300321.rc1557418288@nixpkgs.nixlore.dev>
In-Reply-To: <300321.patch.52eb8850b82e@nixpkgs.nixlore.dev>
References: <300321@nixpkgs.nixlore.dev> <300321.patch.52eb8850b82e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300321#discussion_r1557418288
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
> @@ -1,10 +1,5 @@
>  final: _: {
> -  # TODO:

Don't we want to deprecate `cudaPackages.autoFixElfFiles` too?
