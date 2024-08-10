From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] landrop: init at 0.4.0
Date: Sat, 10 Aug 2024 16:02:08 +0000
Message-ID: <288578.rc1712667464@nixpkgs.nixlore.dev>
In-Reply-To: <288578.patch.0d90f70d3b53@nixpkgs.nixlore.dev>
References: <288578@nixpkgs.nixlore.dev> <288578.patch.0d90f70d3b53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288578#discussion_r1712667464
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/landrop/package.nix b/pkgs/by-name/la/landrop/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/LANDrop/LANDrop/releases/tag/${finalAttrs.src.rev}";
> +    description = "Utility for transferring files to other devices on the same local network";
> +    homepage = "https://landrop.app";
> +    license = with lib.licenses; [
> +      bsd3
> +      cc-by-nc-nd-40 # icon (unfree)

```suggestion
      cc-by-nc-nd-40 # icon
```
