From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aporetic-bin: init at 1.1.0
Date: Fri, 11 Apr 2025 06:10:26 +0000
Message-ID: <397867.rc2038858660@nixpkgs.nixlore.dev>
In-Reply-To: <397867.patch.b3b3e3785637@nixpkgs.nixlore.dev>
References: <397867@nixpkgs.nixlore.dev> <397867.patch.b3b3e3785637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397867#discussion_r2038858660
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aporetic-bin/package.nix b/pkgs/by-name/ap/aporetic-bin/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/protesilaos/aporetic";
> +    description = ''
> +      Custom build of Iosevka with different style and metrics than the default. This is the successor to my "Iosevka Comfy" fonts.

```suggestion
      Custom build of Iosevka with different style and metrics than the default
```
I think this would be more in line with what [the nixpkgs manual suggests](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description)
