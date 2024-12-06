From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: accept `hash` parameter
Date: Fri, 06 Dec 2024 01:35:39 +0000
Message-ID: <342400.rc1872445735@nixpkgs.nixlore.dev>
In-Reply-To: <342400.patch.d0e6b0e17039@nixpkgs.nixlore.dev>
References: <342400@nixpkgs.nixlore.dev> <342400.patch.d0e6b0e17039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342400#discussion_r1872445735
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -372,7 +372,7 @@ in
>            (pkgs.dockerTools.pullImage {
>              imageName = "docker.io/bitnami/keycloak";
>              imageDigest = "sha256:714dfadc66a8e3adea6609bda350345bd3711657b7ef3cf2e8015b526bac2d6b";
> -            sha256 = "0imblp0kw9vkcr7sp962jmj20fpmb3hvd3hmf4cs4x04klnq3k90";
> +            hash = "sha256-IM2BLZ0EdKIZcRWOtuFY9TogZJXCpKtPZnMnPsGlq0Y=";

Since this is touching k3s, do you maybe want to test it? @superherointj 
I am not using docker that much lately.
