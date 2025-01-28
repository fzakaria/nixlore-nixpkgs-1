From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] team-list: create Hyprland team
Date: Tue, 28 Jan 2025 15:06:13 +0000
Message-ID: <377573.rc1932343474@nixpkgs.nixlore.dev>
In-Reply-To: <377573.patch.8277a1b6ab93@nixpkgs.nixlore.dev>
References: <377573@nixpkgs.nixlore.dev> <377573.patch.8277a1b6ab93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377573#discussion_r1932343474
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -521,6 +521,19 @@ with lib.maintainers;
> [...]
> +    members = [
> +      donovanglover
> +      fufexan
> +      johnrtitor
> +      khaneliman
> +    ];
> +    githubTeams = [ "hyprland" ];
> +    scope = "Maintain Hyprland Window Manager and ecosystem";

```suggestion
    scope = "Maintain Hyprland compositor and ecosystem";
```
