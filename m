From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fabric-ai: 1.4.122 -> 1.4.167
Date: Fri, 11 Apr 2025 08:29:00 +0000
Message-ID: <395430.rc2039066114@nixpkgs.nixlore.dev>
In-Reply-To: <395430.rc2039062662@nixpkgs.nixlore.dev>
References: <395430@nixpkgs.nixlore.dev> <395430.rc2039062662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395430#discussion_r2039066114
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fabric-ai/package.nix b/pkgs/by-name/fa/fabric-ai/package.nix
> @@ -7,16 +7,19 @@
> [...]
>    pname = "fabric-ai";
> -  version = "1.4.122";
> +  version = "1.4.167";
>  
>    src = fetchFromGitHub {
>      owner = "danielmiessler";
>      repo = "fabric";
>      rev = "v${version}";

Changes applied
