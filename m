From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-grpc-java: init at 1.73.0
Date: Sat, 14 Jun 2025 15:42:27 +0000
Message-ID: <415329.rc2147005935@nixpkgs.nixlore.dev>
In-Reply-To: <415329.patch.e61405763d87@nixpkgs.nixlore.dev>
References: <415329@nixpkgs.nixlore.dev> <415329.patch.e61405763d87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415329#discussion_r2147005935
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix b/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +      This generates the Java interfaces out of the service definition from a `.proto` file.
> +      It works with the Protobuf Compiler (`protoc`).
> +    '';
> +    changelog = "https://github.com/grpc/grpc-java/releases/tag/v${finalAttrs.version}";
> +    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.progrm_jarvis ];
> +    homepage = "https://checkstyle.org/";

This should point to the right homepage.
