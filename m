From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dashy-ui: init at 3.1.1-unstable-2024-07-14
Date: Wed, 16 Oct 2024 21:56:10 +0000
Message-ID: <349149.rc1803843716@nixpkgs.nixlore.dev>
In-Reply-To: <349149.patch.60bc80aa5cd7@nixpkgs.nixlore.dev>
References: <349149@nixpkgs.nixlore.dev> <349149.patch.60bc80aa5cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349149#discussion_r1803843716
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    rev = "${finalAttrs.version}";
> +    hash = "sha256-lRJ3lI9UUIaw9GWPEy81Dbf4cu6rClA4VjdWejVQN+g=";
> +  };
> +  yarnOfflineCache = fetchYarnDeps {
> +    yarnLock = finalAttrs.src + "/yarn.lock";
> +    hash = "sha256-KVAZIBM47yp1NWYc2esvTwfoAev4q7Wgi0c73PUZRNw=";
> +  };
> +  # - If no settings are passed, use the default config provided by upstream

If these need to be removed I can do so, but I left them in for the first draft. Feedback would be great here
