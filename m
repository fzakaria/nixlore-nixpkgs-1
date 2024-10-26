From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform documentation for the new Darwin SDK pattern
Date: Sat, 26 Oct 2024 00:59:44 +0000
Message-ID: <350395.rc1817489480@nixpkgs.nixlore.dev>
In-Reply-To: <350395.rc1812327950@nixpkgs.nixlore.dev>
References: <350395@nixpkgs.nixlore.dev> <350395.rc1812327950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350395#discussion_r1817489480
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -46,22 +46,195 @@ Some common issues when packaging software for Darwin:
> [...]
>      # ...
> +    nativeBuildInputs = [ bison ];
> +    buildCommand = ''
> +      xcrun bison foo.y # produces foo.tab.c
> +      # ...
> +    '';
> +  }
> +  ```

Fair enough – maybe that could go in the migration section?
