From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-manager-tui: init at 1.1.0
Date: Thu, 10 Jul 2025 09:55:17 +0000
Message-ID: <423993.rc2197187483@nixpkgs.nixlore.dev>
In-Reply-To: <423993.patch.9490dc0ac1cb@nixpkgs.nixlore.dev>
References: <423993@nixpkgs.nixlore.dev> <423993.patch.9490dc0ac1cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423993#discussion_r2197187483
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-manager-tui/package.nix b/pkgs/by-name/sy/systemd-manager-tui/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/Matheus-git/systemd-manager-tui";
> +    description = "Program for managing systemd services through a TUI";
> +    mainProgram = "systemd-manager-tui";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ vuimuich ];
> +  };
> +}

```suggestion
})
```
