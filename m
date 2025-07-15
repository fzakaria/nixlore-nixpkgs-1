From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dearpygui: init at 2.1.1
Date: Tue, 15 Jul 2025 19:13:04 +0000
Message-ID: <425530.rc2208447656@nixpkgs.nixlore.dev>
In-Reply-To: <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev> <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530#discussion_r2208447656
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250715191304.3sNNi_gIc2CDme9WO7kcq16c4Wuo3F1Kyh5O8TMmSxA@z>

> diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  # The project uses cmake internally for building the C++ parts
> +  dontUseCmakeConfigure = true;
> +
> +  pythonImportsCheck = [ "dearpygui" ];
> +
> +  meta = {
> +    description = "A fast and powerful Graphical User Interface Toolkit for Python with minimal dependencies";

```suggestion
    description = "Fast and powerful Graphical User Interface Toolkit for Python with minimal dependencies";
```
