From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxes: 1.3 -> 2.3.0
Date: Tue, 16 Apr 2024 10:00:44 +0000
Message-ID: <304512.rc1567089355@nixpkgs.nixlore.dev>
In-Reply-To: <304512.patch.139a823010b2@nixpkgs.nixlore.dev>
References: <304512@nixpkgs.nixlore.dev> <304512.patch.139a823010b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304512#discussion_r1567089355
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/boxes/default.nix b/pkgs/tools/text/boxes/default.nix
> @@ -1,34 +1,38 @@
> [...]
> +  version = "2.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "ascii-boxes";
>      repo = "boxes";
>      rev = "v${version}";
> -    sha256 = "0b12rsynrmkldlwcb62drk33kk0aqwbj10mq5y5x3hjf626gjwsi";
> +    sha256 = "sha256-/gc/5vDflmEwOtQbtLwRcchyr22rLQcWqs5GrwRxY70=";

https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub

> but hash is currently preferred.
