From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] framework-plymouth: init at 0-unstable-2021-12-20
Date: Sun, 06 Apr 2025 05:17:28 +0000
Message-ID: <396483.rc2030040941@nixpkgs.nixlore.dev>
In-Reply-To: <396483.patch.7ab29bab9528@nixpkgs.nixlore.dev>
References: <396483@nixpkgs.nixlore.dev> <396483.patch.7ab29bab9528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396483#discussion_r2030040941
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-plymouth/package.nix b/pkgs/by-name/fr/framework-plymouth/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    description = "Plymouth boot theme with animated Framework logo";
> +    longDescription = ''
> +      Framework's gear icon spins near the bottom of the screen, while also
> +      enabling their UEFI firmware logo to be displayed in the middle.
> +    '';
> +    homepage = "https://git.sr.ht/~jameskupke/framework-plymouth-theme";
> +    license = licenses.mit;
> +    maintainers = [ "j-pap" ];

```suggestion
    maintainers = with lib.maintainers; [ j-pap ];
```
