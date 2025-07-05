From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbyak: init at 7.28
Date: Sat, 05 Jul 2025 02:00:30 +0000
Message-ID: <420353.rc2186397455@nixpkgs.nixlore.dev>
In-Reply-To: <420353.rc2186394616@nixpkgs.nixlore.dev>
References: <420353@nixpkgs.nixlore.dev> <420353.rc2186394616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420353#discussion_r2186397455
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xb/xbyak/package.nix b/pkgs/by-name/xb/xbyak/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {
> +    description = "JIT assembler for x86/x64 architectures supporting advanced instruction sets up to AVX10.2";
> +    homepage = "https://github.com/herumi/xbyak";
> +    changelog = "https://github.com/herumi/xbyak/blob/v${finalAttrs.version}/doc/changelog.md";
> +    license = lib.licenses.bsd3;

mainProgram not needed, because this is a library. I don't think platforms need to be specified either here.
