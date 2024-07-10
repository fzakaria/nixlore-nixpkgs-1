From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprlandPlugins.hyprgrass: init at 0.7.0, wf-touch: init at 0-unstable-2021-03-19
Date: Wed, 10 Jul 2024 03:46:48 +0000
Message-ID: <325572.rc1671572497@nixpkgs.nixlore.dev>
In-Reply-To: <325572.patch.329af0c3514d@nixpkgs.nixlore.dev>
References: <325572@nixpkgs.nixlore.dev> <325572.patch.329af0c3514d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325572#discussion_r1671572497
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wf/wf-touch/package.nix b/pkgs/by-name/wf/wf-touch/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    hash = "sha256-3YK5YnO0NCwshs1reJFjJ9tIEhTNSS0fPWUDFo3XA3s=";
> +  };
> +
> +  outputs = [
> +    "out"
> +    "dev"
> +  ];
> +

`unstableGitUpdater` here.
