From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart-sass: add passthru.updateScript, 1.69.0 -> 1.70.0
Date: Sun, 21 Jan 2024 00:15:14 +0000
Message-ID: <282442.rc1460694443@nixpkgs.nixlore.dev>
In-Reply-To: <282442.patch.5d3f444f49f5@nixpkgs.nixlore.dev>
References: <282442@nixpkgs.nixlore.dev> <282442.patch.5d3f444f49f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282442#discussion_r1460694443
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dart-sass/update.sh b/pkgs/development/tools/misc/dart-sass/update.sh
> @@ -0,0 +1,45 @@
> [...]
> +  | tail -n1
> +)"
> +
> +cd "$NIXPKGS_DIR"
> +update-source-version dart-sass "$dart_sass_version"
> +update-source-version dart-sass "$embedded_protocol_version" \
> +  --version-key=embedded-protocol-version \
> +  --source-key=embeded-protocol

```suggestion
  --source-key=embedded-protocol
```
