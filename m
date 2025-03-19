From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 19 Mar 2025 12:56:43 +0000
Message-ID: <362414.rc2003267480@nixpkgs.nixlore.dev>
In-Reply-To: <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev> <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#discussion_r2003267480
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,836 @@
> [...]
> +      # There is no such java toolchain, so we introduce one here.
> +      # By providing no version information, the toolchain will set itself to the
> +      # version of $JAVA_HOME/bin/java, just like the local_jdk does.
> +      # To ensure this toolchain gets used, we can set
> +      # --{,tool_}java_runtime_version=local_jdk and rely on the fact no java
> +      # toolchain registered by default uses the local_jdk, making the selection
> +      # unambiguous.
> +      # This toolchain has the advantage that it can use any ambiant java jdk,

```suggestion
      # This toolchain has the advantage that it can use any ambient java jdk,
```

Minor typo here and elsewhere.
