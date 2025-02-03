From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland-workspaces-tui: init at 1.0.2
Date: Mon, 03 Feb 2025 18:08:18 +0000
Message-ID: <379141.rc1939817099@nixpkgs.nixlore.dev>
In-Reply-To: <379141.patch.9de20808ad57@nixpkgs.nixlore.dev>
References: <379141@nixpkgs.nixlore.dev> <379141.patch.9de20808ad57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379141#discussion_r1939817099
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix b/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "terminal-based user interface (TUI) wrapper for the hyprland-workspaces
> +      CLI utility.";
> +    homepage = "https://github.com/Levizor/hyprland-workspaces-tui";
> +    license = licenses.mit;
> +    mainProgram = "hyprland-workspaces-tui";
> +    maintainers = with maintainers; [Levizor];

```suggestion
    maintainers = with lib.maintainers; [ Levizor ];
```
