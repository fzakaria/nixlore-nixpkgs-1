From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errands: init at 45.1.9
Date: Fri, 26 Jan 2024 16:34:56 +0000
Message-ID: <278951.rc1467872354@nixpkgs.nixlore.dev>
In-Reply-To: <278951.rc1467714363@nixpkgs.nixlore.dev>
References: <278951@nixpkgs.nixlore.dev> <278951.rc1467714363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278951#discussion_r1467872354
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/errands/package.nix b/pkgs/by-name/er/errands/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  meta = with lib; {
> +    description = "Manage your tasks";
> +    homepage = "https://github.com/mrvladus/Errands";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ sund3RRR ];

Could you please sort those attributes alphabetically?
