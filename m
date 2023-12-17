From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobus: 1.7.0 -> 1.7.2
Date: Sun, 17 Dec 2023 07:50:47 +0000
Message-ID: <274919.rc1429051925@nixpkgs.nixlore.dev>
In-Reply-To: <274919.rc1429050958@nixpkgs.nixlore.dev>
References: <274919@nixpkgs.nixlore.dev> <274919.rc1429050958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274919#discussion_r1429051925
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -19,14 +19,14 @@
> [...]
> +  version = "1.7.2";
>  
>    src = fetchFromGitHub {
>      owner = "sonosaurus";
>      repo = "sonobus";
> -    rev = version;
> +    rev = finalAttrs.version;
>      sha256 = "sha256-zOPQK5X1E6t53DOjV7qSelyep4+m9aL4tRHqwyeuFQA=";

weird, on my machine it does say finalAttrs (and it's pushed). Not sure what happened there. I'll see if I can have git update it somehow.
