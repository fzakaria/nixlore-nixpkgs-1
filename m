From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland-monitor-attached: init at 0.1.5
Date: Fri, 15 Mar 2024 03:48:04 +0000
Message-ID: <283262.rc1525723700@nixpkgs.nixlore.dev>
In-Reply-To: <283262.patch.49922ef2999d@nixpkgs.nixlore.dev>
References: <283262@nixpkgs.nixlore.dev> <283262.patch.49922ef2999d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283262#discussion_r1525723700
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-monitor-attached/package.nix b/pkgs/by-name/hy/hyprland-monitor-attached/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "hyprland-monitor-attached";
> +  version = "unstable-2023-10-03";
> +
> +  src = fetchFromGitHub {
> +    owner = "coffebar";
> +    repo = pname;

```suggestion
    repo = "hyprland-monitor-attached";
```
Avoid `repo = pname;`
