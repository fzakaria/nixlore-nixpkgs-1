From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindforger: 1.52.0 -> 2.0.0
Date: Sun, 17 Nov 2024 21:23:57 +0000
Message-ID: <314128.rc1845655665@nixpkgs.nixlore.dev>
In-Reply-To: <314128.rc1845502571@nixpkgs.nixlore.dev>
References: <314128@nixpkgs.nixlore.dev> <314128.rc1845502571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314128#discussion_r1845655665
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mindforger/default.nix b/pkgs/applications/editors/mindforger/default.nix
> @@ -1,37 +1,56 @@
> [...]
> +      cd deps/cmark-gfm/build &&
> +      cmake -DCMARK_TESTS=OFF -DCMARK_SHARED=OFF .. &&
> +      cmake --build . --parallel
> +  )'';
>  
>    doCheck = true;
>  
>    patches = [

Well I can't. I just looked at ofborg's build attempt. (You can push your fix with the right hash to test)
