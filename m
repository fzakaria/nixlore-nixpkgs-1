From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibooteditor: init at 1.5.3
Date: Sat, 31 May 2025 16:07:36 +0000
Message-ID: <411030.rc2118011640@nixpkgs.nixlore.dev>
In-Reply-To: <411030.patch.28127a96f06c@nixpkgs.nixlore.dev>
References: <411030@nixpkgs.nixlore.dev> <411030.patch.28127a96f06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411030#discussion_r2118011640
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ef/efibooteditor/package.nix b/pkgs/by-name/ef/efibooteditor/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  postInstall = ''
> +    install -Dm644 $src/LICENSE.txt $out/share/licenses/${finalAttrs.pname}/LICENSE
> +  '';
> +
> +  meta = {
> +    description = "Boot Editor for (U)EFI based systems";
> +    homepage = "https://github.com/Neverous/efibooteditor";
> +    changelog = "https://github.com/Neverous/efibooteditor/releases/tag/v${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/Neverous/efibooteditor/releases/tag/${finalAttrs.src.tag}";
```
