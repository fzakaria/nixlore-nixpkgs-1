From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Mon, 11 Nov 2024 07:19:25 +0000
Message-ID: <354969.rc1836058765@nixpkgs.nixlore.dev>
In-Reply-To: <354969.patch.3f631d658b12@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev> <354969.patch.3f631d658b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#discussion_r1836058765
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -12,6 +12,7 @@
>  
>    cmake,
>    gcc12,
> +  git,

Use gitMinimal.
