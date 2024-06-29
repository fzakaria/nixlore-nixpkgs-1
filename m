From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ear2ctl: init at 0.1.0
Date: Sat, 29 Jun 2024 04:38:05 +0000
Message-ID: <321747.rc1659537920@nixpkgs.nixlore.dev>
In-Reply-To: <321747.patch.93e88d3b5bfb@nixpkgs.nixlore.dev>
References: <321747@nixpkgs.nixlore.dev> <321747.patch.93e88d3b5bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321747#discussion_r1659537920
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/ear2ctl/package.nix b/pkgs/by-name/ea/ear2ctl/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoHash = "sha256-ax+/lvdEOjLnwE3Gvji7aaeF9KXjoOXdlTvxYDo8wGI=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ dbus ];
> +
> +  meta = with lib; {
> +    description = "Controls for the Nothing Ear (2)";

```suggestion
    description = "Linux controller for the Nothing Ear (2)";
```
