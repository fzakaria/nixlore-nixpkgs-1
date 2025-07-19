From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optolith: init at 1.5.2
Date: Sat, 19 Jul 2025 18:35:40 +0000
Message-ID: <423788.rc2217410264@nixpkgs.nixlore.dev>
In-Reply-To: <423788.patch.8c4fb4cd2ec1@nixpkgs.nixlore.dev>
References: <423788@nixpkgs.nixlore.dev> <423788.patch.8c4fb4cd2ec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423788#discussion_r2217410264
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optolith/package.nix b/pkgs/by-name/op/optolith/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    makeWrapper
> +  ];
> +
> +  runtimeInputs = [

I think this should be `propagatedBuildInputs`.
