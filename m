From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314: init at 3.14.0a1
Date: Sat, 27 Sep 2025 17:46:39 +0000
Message-ID: <348940.rc2384260398@nixpkgs.nixlore.dev>
In-Reply-To: <348940.patch.8044c0cc0aec@nixpkgs.nixlore.dev>
References: <348940@nixpkgs.nixlore.dev> <348940.patch.8044c0cc0aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348940#discussion_r2384260398
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16411,15 +16411,25 @@ with pkgs;
> [...]
>  
>    # https://py-free-threading.github.io
>    python313FreeThreading = python313.override {
>      pythonAttr = "python313FreeThreading";
>      enableGIL = false;
>    };
> +  python314FreeThreading = python314.override {
> +    pythonAttr = "python313FreeThreading";

Is there any reason for this to point to 313 version?
