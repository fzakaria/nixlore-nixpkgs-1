From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardinfo2: init at 2.2.4
Date: Wed, 13 Nov 2024 09:22:52 +0000
Message-ID: <330051.rc1839821416@nixpkgs.nixlore.dev>
In-Reply-To: <330051.rc1837082065@nixpkgs.nixlore.dev>
References: <330051@nixpkgs.nixlore.dev> <330051.rc1837082065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330051#discussion_r1839821416
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
> @@ -28,15 +28,15 @@
> [...]
> +  version = "2.2.4";
>  
>    src = fetchFromGitHub {
>      owner = "hardinfo2";
>      repo = "hardinfo2";
> -    rev = "260d4c58520ec38743b8ce6554c89cf622227e90"; # features fixes for nixos
> -    hash = "sha256-r29+r3KWvbdlzP3zVa/AcKT3WavanJvMtQmRDUMDVkU=";
> +    rev = "refs/tags/release-${finalAtrs.version}"; # features fixes for nixos

Outdated comment still exists.
