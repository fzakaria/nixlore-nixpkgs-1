From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubevela: init 1.9.8
Date: Thu, 28 Dec 2023 00:31:53 +0000
Message-ID: <274721.rc1437305341@nixpkgs.nixlore.dev>
In-Reply-To: <274721.rc1437286463@nixpkgs.nixlore.dev>
References: <274721@nixpkgs.nixlore.dev> <274721.rc1437286463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274721#discussion_r1437305341
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubevela/default.nix b/pkgs/applications/networking/cluster/kubevela/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "An application delivery platform to deploy and operate applications in hybrid, multi-cloud environments";
> +    downloadPage = "https://github.com/kubevela/kubevela";
> +    homepage = "https://kubevela.io/";
> +    license = lib.licenses.asl20;
> +    maintainers = [ ];

No problem for me.
