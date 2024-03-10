From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickjs: 2021-12-09 -> 2024-01-13
Date: Sun, 10 Mar 2024 15:43:52 +0000
Message-ID: <287456.rc1518884165@nixpkgs.nixlore.dev>
In-Reply-To: <287456.patch.5d9273922a04@nixpkgs.nixlore.dev>
References: <287456@nixpkgs.nixlore.dev> <287456.patch.5d9273922a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287456#discussion_r1518884165
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/quickjs/default.nix b/pkgs/development/interpreters/quickjs/default.nix
> @@ -6,20 +6,19 @@
> [...]
> +  version = "2024-01-13";
>  
> -  src = fetchFromGitHub {
> -    owner = "bellard";
> -    repo = pname;
> -    rev = "daa35bc1e5d43192098af9b51caeb4f18f73f9f9";
> -    hash = "sha256-BhAsa8tumCQ4jK/TbRbptj2iOIUFFjU1MQYdIrDMpko=";
> +  src = fetchTarball {

??
