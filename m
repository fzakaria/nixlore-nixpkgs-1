From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atomic-{cli,browser,server}: init at 0.40.0
Date: Tue, 29 Apr 2025 14:41:50 +0000
Message-ID: <402598.rc2066729559@nixpkgs.nixlore.dev>
In-Reply-To: <402598.patch.d86473738aee@nixpkgs.nixlore.dev>
References: <402598@nixpkgs.nixlore.dev> <402598.patch.d86473738aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402598#discussion_r2066729559
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atomic-browser/package.nix b/pkgs/by-name/at/atomic-browser/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    cd browser
> +    cp -R ./data-browser/dist/ $out/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A GUI for viewing, editing and browsing Atomic Data";

[Meta naming conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)

```suggestion
    description = "GUI for viewing, editing and browsing Atomic Data";
```
