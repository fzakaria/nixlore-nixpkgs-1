From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu: init at 22.1.0
Date: Tue, 01 Oct 2024 20:27:14 +0000
Message-ID: <345248.rc1783491524@nixpkgs.nixlore.dev>
In-Reply-To: <345248.rc1780050975@nixpkgs.nixlore.dev>
References: <345248@nixpkgs.nixlore.dev> <345248.rc1780050975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345248#discussion_r1783491524
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wgpu/package.nix b/pkgs/by-name/wg/wgpu/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  buildInputs =
> +    [
> +      fontconfig
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin (
> +      with darwin.apple_sdk.frameworks;
> +      [
> +        CoreServices

Not resolved...
