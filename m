From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vibrantLinux: init at 2.1.10
Date: Thu, 07 Dec 2023 00:53:38 +0000
Message-ID: <272579.rc1418169895@nixpkgs.nixlore.dev>
In-Reply-To: <272579.patch.0906f092402a@nixpkgs.nixlore.dev>
References: <272579@nixpkgs.nixlore.dev> <272579.patch.0906f092402a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272579#discussion_r1418169895
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvibrant/package.nix b/pkgs/by-name/li/libvibrant/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = with lib; {
> +    description = "A simple library to adjust color saturation of X11 outputs.";
> +    homepage = "https://github.com/libvibrant/libvibrant";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    mainProgram = "vibrant-cli";
> +  };
> +}

```suggestion
}

```
