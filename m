From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Wed, 01 Nov 2023 03:04:34 +0000
Message-ID: <262152.rc1378347581@nixpkgs.nixlore.dev>
In-Reply-To: <262152.patch.e8e45bc82ee3@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev> <262152.patch.e8e45bc82ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#discussion_r1378347581
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -0,0 +1,603 @@
> [...]
> +    # argument if it's found to be an empty string.
> +    ../trim-last-argument-to-gcc-if-empty.patch
> +
> +    # XXX: This seems merged / not a real problem. See PR.
> +    # TODO: Remove when protobuf tests confirm it is not needed.
> +    # `java_proto_library` ignores `strict_proto_deps`
> +    # https://github.com/bazelbuild/bazel/pull/16146
> +    # ./strict_proto_deps.patch

Remove.
