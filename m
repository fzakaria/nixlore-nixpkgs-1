From: "charlieegan3" <charlieegan3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opa-envoy-plugin: init at 1.1.0-envoy-1
Date: Tue, 11 Feb 2025 20:36:41 +0000
Message-ID: <381198.rc1951567170@nixpkgs.nixlore.dev>
In-Reply-To: <381198.rc1951324416@nixpkgs.nixlore.dev>
References: <381198@nixpkgs.nixlore.dev> <381198.rc1951324416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381198#discussion_r1951567170
X-GitHub-Login: charlieegan3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opa-envoy-plugin/package.nix b/pkgs/by-name/op/opa-envoy-plugin/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      # If wasm is enabled verify it works
> +      $out/bin/opa eval -t wasm 'trace("hello from wasm")'
> +    ''}
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  meta = with lib; {

Thanks, have updated this now and amended my commit.
