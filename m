From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: init at 8293_stable
Date: Fri, 05 Jul 2024 15:35:15 +0000
Message-ID: <324183.rc1666939881@nixpkgs.nixlore.dev>
In-Reply-To: <324183.patch.ad3a9e9cab0a@nixpkgs.nixlore.dev>
References: <324183@nixpkgs.nixlore.dev> <324183.patch.ad3a9e9cab0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324183#discussion_r1666939881
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avdump3/package.nix b/pkgs/by-name/av/avdump3/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    chmod +x $out/bin/avdump3
> +  '';
> +
> +  dontPatchELF = true;
> +
> +  meta = {
> +    mainProgram = "avdump3";
> +    description = "Tool for extracting audio/video metadata from media files and uploading it to AniDB";

```suggestion
    description = "Extracting audio/video metadata from media files and uploading it to AniDB";
```
