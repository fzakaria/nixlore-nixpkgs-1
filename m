From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] listmonk: 2.5.1 -> 3.0.0
Date: Thu, 29 Feb 2024 11:30:52 +0000
Message-ID: <286523.rc1507429826@nixpkgs.nixlore.dev>
In-Reply-To: <286523.patch.1d399850788f@nixpkgs.nixlore.dev>
References: <286523@nixpkgs.nixlore.dev> <286523.patch.1d399850788f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286523#discussion_r1507429826
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/listmonk/default.nix b/pkgs/servers/mail/listmonk/default.nix
> @@ -1,25 +1,17 @@
> [...]
> +  version = "3.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "knadh";
>      repo = "listmonk";
>      rev = "v${version}";
> -    sha256 = "sha256-gCnIblc83CmG1auvYYxqW/xBl6Oy1KHGkqSY/3yIm3I=";
> +    sha256 = "sha256-Bd8Wl0sXGor0wtibbuOZVv3r5tPYELRnZnx30GpuaUA=";

I get `sha256-eNX+2ens+mz2V8ZBHtFFHDVbi64AAiiREElMjh67Dd8=`.
