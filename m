From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recaf: init at 4.0-unstable-2024-12-11
Date: Mon, 11 Nov 2024 02:52:18 +0000
Message-ID: <350589.rc1835896010@nixpkgs.nixlore.dev>
In-Reply-To: <350589.patch.5e34a41d85da@nixpkgs.nixlore.dev>
References: <350589@nixpkgs.nixlore.dev> <350589.patch.5e34a41d85da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350589#discussion_r1835896010
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recaf/package.nix b/pkgs/by-name/re/recaf/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    homepage = "https://github.com/Col-E/Recaf";
> +    platforms = jdk.meta.platforms;
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ nartsiss ];
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +      binaryBytecode
> +    ];

missing `mainProgram`
