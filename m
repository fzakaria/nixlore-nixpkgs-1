From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arq: init at 7.35.1
Date: Tue, 10 Jun 2025 17:12:41 +0000
Message-ID: <410408.rc2138399029@nixpkgs.nixlore.dev>
In-Reply-To: <410408.patch.890bc4af2783@nixpkgs.nixlore.dev>
References: <410408@nixpkgs.nixlore.dev> <410408.patch.890bc4af2783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410408#discussion_r2138399029
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arq/package.nix b/pkgs/by-name/ar/arq/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  dontBuild = true;
> +
> +  # Arq is notarized
> +  dontFixup = true;
> +
> +  meta = {
> +    changelog = "https://www.arqbackup.com/download/arqbackup/arq7_release_notes.html";
> +    description = "Arq® automatically backs up all your Macs and Windows PCs.";

```suggestion
    description = "Arq® automatically backs up all your Macs and Windows PCs";
```
https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
