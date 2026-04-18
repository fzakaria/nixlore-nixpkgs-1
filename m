From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muon-ssh: init at 3.0.0
Date: Sat, 18 Apr 2026 22:25:24 +0000
Message-ID: <401886.rc3105930246@nixpkgs.nixlore.dev>
In-Reply-To: <401886.patch.8b908971f13c@nixpkgs.nixlore.dev>
References: <401886@nixpkgs.nixlore.dev> <401886.patch.8b908971f13c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401886#discussion_r3105930246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muon-ssh/package.nix b/pkgs/by-name/mu/muon-ssh/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    copyDesktopItems
> +  ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      exec = meta.mainProgram;
> +      icon = pname;

```suggestion
      name = "muon-ssh";
      exec = meta.mainProgram;
      icon = "muon-ssh";
```
