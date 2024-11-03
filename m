From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.1
Date: Sun, 03 Nov 2024 12:49:44 +0000
Message-ID: <318292.rc1826975359@nixpkgs.nixlore.dev>
In-Reply-To: <318292.patch.e15413b64097@nixpkgs.nixlore.dev>
References: <318292@nixpkgs.nixlore.dev> <318292.patch.e15413b64097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318292#discussion_r1826975359
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  vendorHash = "sha256-g6YtayaXntIhtPvKfbNlL08f6yL4u3hU8ZRyeSSD00I=";
> +  sourceRoot = "${src.name}/flytectl";
> +
> +  meta = with lib; {
> +    description = "Command-line Interface for Flyte";
> +    homepage = "https://github.com/flyteorg/flyte";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.kdhingra307 ];

```suggestion
  meta = {
    description = "Command-line Interface for Flyte";
    homepage = "https://github.com/flyteorg/flyte";
    license = lib.licenses.asl20;
    maintainers = [ lib.maintainers.kdhingra307 ];
```
