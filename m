From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piped: init at 0-unstable-2024-11-04
Date: Fri, 22 Nov 2024 11:20:24 +0000
Message-ID: <354259.rc1853759253@nixpkgs.nixlore.dev>
In-Reply-To: <354259.patch.369019355665@nixpkgs.nixlore.dev>
References: <354259@nixpkgs.nixlore.dev> <354259.patch.369019355665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354259#discussion_r1853759253
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piped/package.nix b/pkgs/by-name/pi/piped/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    hash = "sha256-WtZfRZFRV9I1iBlAoV69GGFjdiQhTSBG/iiEadPVcys=";
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    homepage = "https://github.com/TeamPiped/Piped";
> +    description = "An alternative privacy-friendly YouTube frontend which is efficient by design.";

```suggestion
    description = "Efficient and privacy-friendly YouTube frontend";
```
