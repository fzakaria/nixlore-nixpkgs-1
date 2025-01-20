From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ox: fix GPL variants from "only" to "plus"
Date: Mon, 20 Jan 2025 09:24:21 +0000
Message-ID: <375259.rc1922063872@nixpkgs.nixlore.dev>
In-Reply-To: <375259.patch.945d303d529b@nixpkgs.nixlore.dev>
References: <375259@nixpkgs.nixlore.dev> <375259.patch.945d303d529b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375259#discussion_r1922063872
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/ox/package.nix b/pkgs/by-name/ox/ox/package.nix
> @@ -34,7 +34,7 @@ rustPlatform.buildRustPackage rec {
>      description = "Independent Rust text editor that runs in your terminal";
>      homepage = "https://github.com/curlpipe/ox";
>      changelog = "https://github.com/curlpipe/ox/releases/tag/${version}";
> -    license = licenses.gpl2Only;
> +    license = licenses.gpl2Plus;

```suggestion
    license = licenses.gpl2;
```

Should I use deprecated ID for this case? https://github.com/NixOS/nixpkgs/blob/5792ff1913926ee5b57b55a0690abf292021f626/lib/licenses.nix#L1374-L1378
https://github.com/Homebrew/homebrew-core/pull/204891#issuecomment-2601854038
