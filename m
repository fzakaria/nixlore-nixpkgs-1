From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-server-runner: init at 1.0.0
Date: Fri, 25 Apr 2025 19:41:32 +0000
Message-ID: <400146.rc2060796615@nixpkgs.nixlore.dev>
In-Reply-To: <400146.patch.0e1111974587@nixpkgs.nixlore.dev>
References: <400146@nixpkgs.nixlore.dev> <400146.patch.0e1111974587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400146#discussion_r2060796615
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasm-server-runner/package.nix b/pkgs/by-name/wa/wasm-server-runner/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  cargoHash = "sha256-FrnCmfSRAePZuWLC1/iRJ87CwLtgWRpbk6nJLyQQIT8=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Cargo run for the browser";
> +    mainProgram = "wasm-server-runner";
> +    homepage = "https://github.com/jakobhellermann/wasm-server-runner";

```suggestion
    homepage = "https://github.com/jakobhellermann/wasm-server-runner";
    changelog = "https://github.com/jakobhellermann/wasm-server-runner/releases/tag/v${finalAttrs.version}";
```
