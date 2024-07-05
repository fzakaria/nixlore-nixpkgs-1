From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: init at 8293_stable
Date: Fri, 05 Jul 2024 17:14:21 +0000
Message-ID: <324183.rc1667007505@nixpkgs.nixlore.dev>
In-Reply-To: <324183.rc1666939881@nixpkgs.nixlore.dev>
References: <324183@nixpkgs.nixlore.dev> <324183.rc1666939881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324183#discussion_r1667007505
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

Hmm, I don't think I agree with this one. Making the description a gerund (actually two conjoined gerunds, "extracting" and "uploading") sounds awkward to me. Plenty of packages' descriptions follow the pattern of "tool for", "program for", "app for", etc., even looking only at the relatively recent packages in `pkgs/by-name/`.
