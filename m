From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uchecker: init at 0.1.2
Date: Wed, 17 Jan 2024 21:32:34 +0000
Message-ID: <281401.rc1456508827@nixpkgs.nixlore.dev>
In-Reply-To: <281401.patch.4d1d4646186c@nixpkgs.nixlore.dev>
References: <281401@nixpkgs.nixlore.dev> <281401.patch.4d1d4646186c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281401#discussion_r1456508827
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/uchecker/package.nix b/pkgs/by-name/uc/uchecker/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [
> +    "uchecker"
> +  ];
> +
> +  meta = with lib; {

Could you add sourceProvenance as well to meta ? (see : https://nixos.org/manual/nixpkgs/unstable/#lib.sourceTypes.fromSource)
