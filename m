From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] av1an: init at 0.4.2
Date: Mon, 03 Jun 2024 08:39:35 +0000
Message-ID: <292948.rc1624039343@nixpkgs.nixlore.dev>
In-Reply-To: <292948.patch.767cf0c71478@nixpkgs.nixlore.dev>
References: <292948@nixpkgs.nixlore.dev> <292948.patch.767cf0c71478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292948#discussion_r1624039343
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/av1an-unwrapped/package.nix b/pkgs/by-name/av/av1an-unwrapped/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mainProgram = "av1an";
> +    homepage = "https://github.com/master-of-zen/Av1an";
> +    description = "Cross-platform command-line encoding framework";
> +    longDescription = ''
> +      Cross-platform command-line AV1 / VP9 / HEVC / H264 encoding framework with per scene quality encoding.
> +      It can increase your encoding speed and improve cpu utilization by running multiple encoder processes in parallel.
> +    '';
> +    changelog = "https://github.com/master-of-zen/Av1an/releases/tag/${av1an-unwrapped.version}";

```suggestion
    changelog = "https://github.com/master-of-zen/Av1an/releases/tag/${version}";
```
