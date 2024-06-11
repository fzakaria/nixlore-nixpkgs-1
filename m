From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] streamdeck-ui: 3.1.0 -> 4.1.2
Date: Tue, 11 Jun 2024 13:03:29 +0000
Message-ID: <318899.rc1634851330@nixpkgs.nixlore.dev>
In-Reply-To: <318899.patch.5881753f6213@nixpkgs.nixlore.dev>
References: <318899@nixpkgs.nixlore.dev> <318899.patch.5881753f6213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318899#discussion_r1634851330
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
> @@ -1,69 +1,89 @@
> [...]
> +  version = "4.1.2";
>  
>    src = fetchFromGitHub {
>      repo = "streamdeck-linux-gui";
>      owner = "streamdeck-linux-gui";
>      rev = "v${version}";
> -    sha256 = "sha256-AIE9j022L4WSlHBAu3TT5uE4Ilgk/jYSmU03K8Hs8xY=";
> +    sha256 = "sha256-CSsFPGnKVQUCND6YOA9kfO41KS85C57YL9LcrWlQRKo=";

Use `hash`.
