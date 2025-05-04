From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autobase: init at 7.7.0
Date: Sun, 04 May 2025 11:28:13 +0000
Message-ID: <403638.rc2072591474@nixpkgs.nixlore.dev>
In-Reply-To: <403638.patch.d5ecbe5676c2@nixpkgs.nixlore.dev>
References: <403638@nixpkgs.nixlore.dev> <403638.patch.d5ecbe5676c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403638#discussion_r2072591474
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobase/package.nix b/pkgs/by-name/au/autobase/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  postPatch = ''
> +    cp ${./package-lock.json} ./package-lock.json
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A concise multiwriter for data structures with Hypercore";

```suggestion
    description = "Concise multiwriter for data structures with Hypercore";
```
