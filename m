From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mac-robber: init at 1.02
Date: Thu, 25 Apr 2024 06:05:43 +0000
Message-ID: <289532.rc1578916845@nixpkgs.nixlore.dev>
In-Reply-To: <289532.patch.f5ffe147c877@nixpkgs.nixlore.dev>
References: <289532@nixpkgs.nixlore.dev> <289532.patch.f5ffe147c877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289532#discussion_r1578916845
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mac-robber/package.nix b/pkgs/by-name/ma/mac-robber/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A digital investigation tool that collects data from allocated files in a mounted file system";
> +    mainProgram = "mac-robber";
> +    homepage = "https://www.sleuthkit.org/mac-robber/";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;
> +    license = licenses.gpl2Plus;

```suggestion
    license = licenses.gpl2Only;
```
