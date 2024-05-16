From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dosbox-staging: 0.80.1 -> 0.81.1
Date: Thu, 16 May 2024 02:58:26 +0000
Message-ID: <310664.rc1602526961@nixpkgs.nixlore.dev>
In-Reply-To: <310664.rc1597792319@nixpkgs.nixlore.dev>
References: <310664@nixpkgs.nixlore.dev> <310664.rc1597792319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310664#discussion_r1602526961
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -1,144 +1,87 @@
> [...]
> +  libsndfile,
> +  makeWrapper,
> +  meson,
> +  ninja,
> +  opusfile,
> +  pkg-config,
> +  speexdsp,
> +  nix-update-script,

I was hoping if we could reach an agreement, but well, it is what it is.
If upstream versioning scheme changes in the foreseeable future, nix-update-script would still work, because that's how flexible it is.

I am not planning to mass update packages using the tool, nor I have seen nixpkgs mass updates packages (unless in very specific cases such as GNOME 46/issues).

Even if ryantm-r ends up auto bumping this, along with other packages in batch, I am positive that the PR will atleast be reviewed by a human.
