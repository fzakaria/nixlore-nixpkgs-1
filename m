From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krohnkite: init at 0.9.7
Date: Mon, 09 Sep 2024 12:14:14 +0000
Message-ID: <340606.rc1750146622@nixpkgs.nixlore.dev>
In-Reply-To: <340606.rc1750120166@nixpkgs.nixlore.dev>
References: <340606@nixpkgs.nixlore.dev> <340606.rc1750120166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340606#discussion_r1750146622
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  nodejs = nodejs_22;
> +
> +  nativeBuildInputs = [
> +    kpackage
> +    p7zip
> +    kwin
> +    git

7z is used in the makefile to create the installable kwinscript. I could replace with zip if preferable?
Git to add the git rev to the metadata, can be ommitted I think.
