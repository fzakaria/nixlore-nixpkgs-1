From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopamine: init at 3.0.0-preview.26
Date: Wed, 03 Jul 2024 05:59:49 +0000
Message-ID: <315465.rc1663540793@nixpkgs.nixlore.dev>
In-Reply-To: <315465.patch.4cb753500b85@nixpkgs.nixlore.dev>
References: <315465@nixpkgs.nixlore.dev> <315465.patch.4cb753500b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315465#discussion_r1663540793
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dopamine/package.nix b/pkgs/by-name/do/dopamine/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      cp -r ${contents}/usr/share/icons $out/share
> +    '';
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
> +
> +  meta = {
> +    changelog = "https://github.com/digimezzo/dopamine/blob/${version}/CHANGELOG.md";
> +    description = "The audio player that keeps it simple";

```suggestion
    description = "Audio player that keeps it simple";
```
