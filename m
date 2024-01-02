From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten_3_1_49: init at 3.1.49
Date: Tue, 02 Jan 2024 17:57:14 +0000
Message-ID: <278294.rc1439684870@nixpkgs.nixlore.dev>
In-Reply-To: <278294.patch.e5c487f69309@nixpkgs.nixlore.dev>
References: <278294@nixpkgs.nixlore.dev> <278294.patch.e5c487f69309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278294#discussion_r1439684870
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/3.1.49.nix b/pkgs/development/compilers/emscripten/3.1.49.nix
> @@ -0,0 +1,141 @@
> [...]
> +    bintools = emscripten;
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/emscripten-core/emscripten";
> +    description = "An LLVM-to-JavaScript Compiler";
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ qknight matthewbauer raitobezarius willcohen ];

I recommend keeping just us two, @sternenseemann would you co-maintain with us this version?
