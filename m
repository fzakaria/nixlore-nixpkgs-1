From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypercore: init at 11.7.0
Date: Fri, 02 May 2025 07:35:45 +0000
Message-ID: <403381.rc2071221430@nixpkgs.nixlore.dev>
In-Reply-To: <403381.patch.a580c9b1b26a@nixpkgs.nixlore.dev>
References: <403381@nixpkgs.nixlore.dev> <403381.patch.a580c9b1b26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403381#discussion_r2071221430
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypercore/package.nix b/pkgs/by-name/hy/hypercore/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +    update-source-version hypercore "$version"
> +  '';
> +
> +  meta = {
> +    description = "Hypercore is a secure, distributed append-only log.";
> +    homepage = "https://github.com/holepunchto/hypercore.git";
> +    license = lib.licenses.gpl3Plus;

The license should be MIT, right? both in the [upstream repo](https://github.com/holepunchto/hypercore/blob/main/LICENSE) and in [NGIpkgs](https://github.com/ngi-nix/ngipkgs/blob/75f282f1affd6874c48eb75e5255ec68ac5118cc/pkgs/by-name/hypercore/dream2.nix#L32). Why was this changed?

```suggestion
    license = lib.licenses.mit;
```
