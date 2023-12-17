From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobus: 1.7.0 -> 1.7.2
Date: Sun, 17 Dec 2023 07:46:22 +0000
Message-ID: <274919.rc1429050958@nixpkgs.nixlore.dev>
In-Reply-To: <274919.patch.17156e1cf3dc@nixpkgs.nixlore.dev>
References: <274919@nixpkgs.nixlore.dev> <274919.patch.17156e1cf3dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274919#discussion_r1429050958
X-GitHub-Login: kirillrdy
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

why is sha256 not updated ? also it should be using `hash` attribute
