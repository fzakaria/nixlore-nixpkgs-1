From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a-keys-path: init at 0.7.1
Date: Fri, 28 Feb 2025 12:18:57 +0000
Message-ID: <373994.rc1975320470@nixpkgs.nixlore.dev>
In-Reply-To: <373994.patch.ed500e2ebe6e@nixpkgs.nixlore.dev>
References: <373994@nixpkgs.nixlore.dev> <373994.patch.ed500e2ebe6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373994#discussion_r1975320470
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/a-/a-keys-path/package.nix b/pkgs/by-name/a-/a-keys-path/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-i9INPB883/0fmtZgJpVpsA/7Q51DHOMWvkLF9hKE6gQ=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    copyDesktopItems
> +    godot3-headless

```suggestion
    godot3-headless
    
    # Cannot create file '/homeless-shelter/.config/godot/projects/...'
    writableTmpDirAsHomeHook
```
