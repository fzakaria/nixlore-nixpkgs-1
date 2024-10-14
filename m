From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Mon, 14 Oct 2024 13:04:37 +0000
Message-ID: <338264.rc1799466160@nixpkgs.nixlore.dev>
In-Reply-To: <338264.patch.097532a3ccd2@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev> <338264.patch.097532a3ccd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1799466160
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -1,77 +1,60 @@
> [...]
> +  buildJdk,
> +  runJdk,
>    # Always assume all markers valid (this is needed because we remove markers; they are non-deterministic).
>    # Also, don't clean up environment variables (so that NIX_ environment variables are passed to compilers).
> -, enableNixHacks ? false
> -, version ? "7.1.2"
> +  enableNixHacks ? false,
> +  version ? "7.3.1",

7.3.2 is also available now
