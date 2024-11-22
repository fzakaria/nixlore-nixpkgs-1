From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traccar: init at 6.5
Date: Fri, 22 Nov 2024 12:39:17 +0000
Message-ID: <354732.rc1853853518@nixpkgs.nixlore.dev>
In-Reply-To: <354732.patch.9293bc7d55ae@nixpkgs.nixlore.dev>
References: <354732@nixpkgs.nixlore.dev> <354732.patch.9293bc7d55ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354732#discussion_r1853853518
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traccar/package.nix b/pkgs/by-name/tr/traccar/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +      cp -a $dir $out
> +    done
> +    mkdir $out/bin
> +    cp tracker-server.jar $out/tracker-server.jar
> +  '';
> +
> +  meta = with lib; {
> +    description = "Traccar, an open source GPS tracking system.";

```suggestion
    description = "Open source GPS tracking system";
```
