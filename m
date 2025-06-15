From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-grpc-java: init at 1.73.0
Date: Sun, 15 Jun 2025 09:32:41 +0000
Message-ID: <415329.rc2147506261@nixpkgs.nixlore.dev>
In-Reply-To: <415329.rc2135891247@nixpkgs.nixlore.dev>
References: <415329@nixpkgs.nixlore.dev> <415329.rc2135891247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415329#discussion_r2147506261
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grpc-protoc-gen-java/package.nix b/pkgs/by-name/gr/grpc-protoc-gen-java/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +      It works with the Protobuf Compiler (`protoc`).
> +    '';
> +    changelog = "https://github.com/grpc/grpc-java/releases/tag/v${finalAttrs.version}";
> +    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.progrm_jarvis ];
> +    homepage = "https://checkstyle.org/";
> +    platforms = with lib.platforms; linux ++ darwin ++ windows;

Replaced with the list of specific platforms
