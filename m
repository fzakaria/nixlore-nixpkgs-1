From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: init at 8293_stable
Date: Sat, 06 Jul 2024 20:12:50 +0000
Message-ID: <324183.rc1667431214@nixpkgs.nixlore.dev>
In-Reply-To: <324183.rc1666939881@nixpkgs.nixlore.dev>
References: <324183@nixpkgs.nixlore.dev> <324183.rc1666939881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324183#discussion_r1667431214
X-GitHub-Login: kini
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

At some point there were some style guidelines added to the READMEs: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

According to those guidelines, the description shouldn't start with an article like "A" or "The". On the other hand the guidelines also say that the description should be a "sentence" but that would require a verb -- doesn't make much sense to me :)
