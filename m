From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetui: init at 1.5.3
Date: Fri, 20 Sep 2024 09:23:47 +0000
Message-ID: <342818.rc1768280286@nixpkgs.nixlore.dev>
In-Reply-To: <342818.patch.c4fc0521a90c@nixpkgs.nixlore.dev>
References: <342818@nixpkgs.nixlore.dev> <342818.patch.c4fc0521a90c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342818#discussion_r1768280286
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubetui/package.nix b/pkgs/by-name/ku/kubetui/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/sarub0b0/kubetui";
> +    changelog = "https://github.com/sarub0b0/kubetui/releases/tag/v${version}";
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    license = lib.licenses.mit;
> +    description = "Intuitive TUI tool for real-time monitoring and exploration of Kubernetes resources.";

must not end in period
