From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.orbax-checkpoint: init at 0.5.3
Date: Fri, 17 Nov 2023 01:32:29 +0000
Message-ID: <266467.rc1396569918@nixpkgs.nixlore.dev>
In-Reply-To: <266467.patch.1a06b7f1290c@nixpkgs.nixlore.dev>
References: <266467@nixpkgs.nixlore.dev> <266467.patch.1a06b7f1290c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266467#discussion_r1396569918
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  passthru.tests = {
> +    check = self.overridePythonAttrs (_: { doCheck = true; });
> +  };
> +
> +  pythonImportsCheck = [ "orbax.checkpoint" ];
> +
> +  meta = with lib; {
> +    description = "Orbax Checkpoint";

`orbax-checkpoint` is `Orbax Checkpoint`, that's a nice description.😵‍💫

How about citing `A checkpointing library oriented towards JAX user`?
https://github.com/google/orbax/blob/8ab806ce17186a5f0700a52aa089d8317d8d03bf/README.md?plain=1#L16
