From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwok: init at 0.6.0
Date: Wed, 11 Sep 2024 11:46:34 +0000
Message-ID: <341012.rc1754210750@nixpkgs.nixlore.dev>
In-Reply-To: <341012.patch.45299badd82b@nixpkgs.nixlore.dev>
References: <341012@nixpkgs.nixlore.dev> <341012.patch.45299badd82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341012#discussion_r1754210750
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kw/kwok/package.nix b/pkgs/by-name/kw/kwok/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  doCheck = false; # docker is need for test
> +
> +  meta = {
> +    description = "Simulate massive Kubernetes clusters with low resource usage locally without kubelet";
> +    homepage = "https://kwok.sigs.k8s.io";
> +    changelog = "https://github.com/kubernetes-sigs/kwok/releases/tag/v${version}";
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];

missing `mainProgram`
