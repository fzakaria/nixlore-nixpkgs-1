From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dssat: init at 4.8.2.12
Date: Tue, 25 Jun 2024 14:12:58 +0000
Message-ID: <315025.rc1652902539@nixpkgs.nixlore.dev>
In-Reply-To: <315025.rc1652874806@nixpkgs.nixlore.dev>
References: <315025@nixpkgs.nixlore.dev> <315025.rc1652874806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315025#discussion_r1652902539
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dssat/package.nix b/pkgs/by-name/ds/dssat/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    cp ${charLimitPatch} ./limit-path.patch
> +    ${lib.getExe' dos2unix "unix2dos"} ./limit-path.patch
> +    patch --binary -p1 < ./limit-path.patch
> +    runHook postPatchPhase
> +  '';
> +
> +  nativeBuildInputs = [
> +    cmake

Thank you @OPNA2608 , all changed applied! :+1:
