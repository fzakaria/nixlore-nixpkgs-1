From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-tasks: 0-unstable-2024-04-30 -> 0.1.0 + rename to tasks
Date: Thu, 04 Jul 2024 13:50:10 +0000
Message-ID: <324528.rc1665742435@nixpkgs.nixlore.dev>
In-Reply-To: <324528.rc1665728624@nixpkgs.nixlore.dev>
References: <324528@nixpkgs.nixlore.dev> <324528.rc1665728624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324528#discussion_r1665742435
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tasks/package.nix b/pkgs/by-name/ta/tasks/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Simple task management application for the COSMIC desktop";
> +    homepage = "https://github.com/edfloreshz/tasks";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ GaetanLepage ];
> +    platforms = platforms.linux;

Same as for [oboete](https://github.com/NixOS/nixpkgs/pull/324537#discussion_r1665637227): those applications are Linux only (relying on wayland libraries).
