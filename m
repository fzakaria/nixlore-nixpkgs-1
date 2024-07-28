From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simp: init at 3.5.3
Date: Sun, 28 Jul 2024 20:28:56 +0000
Message-ID: <315825.rc1694319287@nixpkgs.nixlore.dev>
In-Reply-To: <315825.patch.cf949dce2c86@nixpkgs.nixlore.dev>
References: <315825@nixpkgs.nixlore.dev> <315825.patch.cf949dce2c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315825#discussion_r1694319287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simp/package.nix b/pkgs/by-name/si/simp/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-NALVHcU+NhCT5w+pn6WhP+cFGPuDhnPt+IDNHN/oqls=";
> +  };
> +
> +  cargoHash = "sha256-Wp50ldXGy7MLQTnvZDx3LIr8jLBpkoCrh0/xPowIn54=";
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook

This is a source package. Please use patchelf to fix small issues in the upstream build system
