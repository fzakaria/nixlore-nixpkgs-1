From: "myamusashi" <myamusashi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper: 2.4 -> 2.5
Date: Tue, 11 Feb 2025 10:52:01 +0000
Message-ID: <380855.rc1950626310@nixpkgs.nixlore.dev>
In-Reply-To: <380855.rc1950473663@nixpkgs.nixlore.dev>
References: <380855@nixpkgs.nixlore.dev> <380855.rc1950473663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380855#discussion_r1950626310
X-GitHub-Login: myamusashi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waypaper/package.nix b/pkgs/by-name/wa/waypaper/package.nix
> @@ -9,14 +9,14 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "anufrievroman";
>      repo = "waypaper";
>      tag = version;
> -    hash = "sha256-bNh8WWSLgCV8PLFvDn/+AEcNOazxMEKEYv7n+L9ABTA=";
> +    hash = "sha256-g1heJUBVJzRZXcNQCwRcqp6cTUaroKVpcTjG0KldlxU%3D";

Yeah, didn't realize that one
