From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-ai: init at v0.0.9
Date: Wed, 04 Jun 2025 13:05:44 +0000
Message-ID: <408030.rc2126553904@nixpkgs.nixlore.dev>
In-Reply-To: <408030.rc2094156621@nixpkgs.nixlore.dev>
References: <408030@nixpkgs.nixlore.dev> <408030.rc2094156621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408030#discussion_r2126553904
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-ai/package.nix b/pkgs/by-name/ku/kubectl-ai/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "AI powered Kubernetes Assistant";
> +    homepage = "https://github.com/GoogleCloudPlatform/kubectl-ai";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ pilz ];
> +    mainProgram = "kubectl-ai";

After a chat on Matrix. We ageed that this isn't a vulnerability perse and the package is doing what it's saying it'll do.

https://matrix.to/#/!CTCrFzsBPYmDLmrja4:0upti.me/$-_nR49StscORmsy6uk_kUIFWsMcFH7cZUq3osfr1FcI?via=nixos.org&via=matrix.org&via=tchncs.de

Merging.
