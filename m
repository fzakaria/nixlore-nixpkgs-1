From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legendsviewer-next: init at 1.2.5
Date: Tue, 12 May 2026 00:38:15 +0000
Message-ID: <405918.rc3222977862@nixpkgs.nixlore.dev>
In-Reply-To: <405918.patch.82878a868896@nixpkgs.nixlore.dev>
References: <405918@nixpkgs.nixlore.dev> <405918.patch.82878a868896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405918#discussion_r3222977862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legendsviewer-next/package.nix b/pkgs/by-name/le/legendsviewer-next/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +    # Version matches expected
> +    curl -f http://localhost:15421/api/version | grep ${version}
> +
> +    kill -KILL "$COPROC_PID"
> +
> +    runHook postInstallCheck
> +  '';

Can it be that this just hangs on darwin?

https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25704516107/job/75471643293#step:6:921
