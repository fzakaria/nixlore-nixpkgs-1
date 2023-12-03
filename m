From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusuma: 3.1.0 -> 3.3.1
Date: Sun, 03 Dec 2023 15:49:59 +0000
Message-ID: <271867.rc1413141640@nixpkgs.nixlore.dev>
In-Reply-To: <271867.patch.1ccdf7c36905@nixpkgs.nixlore.dev>
References: <271867@nixpkgs.nixlore.dev> <271867.patch.1ccdf7c36905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271867#discussion_r1413141640
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fusuma/Gemfile.lock b/pkgs/tools/inputmethods/fusuma/Gemfile.lock
> @@ -1,35 +1,32 @@
> [...]
> -    ruby-dbus (0.19.0)
> +    rexml (3.2.6)
> +    ruby-dbus (0.23.1)
>        rexml
>  
>  PLATFORMS
> -  ruby
> +  aarch64-linux

Why are we dropping support for other architectures?
