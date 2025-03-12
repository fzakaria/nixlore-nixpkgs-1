From: "joyfulcat" <joyfulcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Wed, 12 Mar 2025 09:03:38 +0000
Message-ID: <388679.rc1990997590@nixpkgs.nixlore.dev>
In-Reply-To: <388679.rc1990406091@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev> <388679.rc1990406091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#discussion_r1990997590
X-GitHub-Login: joyfulcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waterfox/package.nix b/pkgs/by-name/wa/waterfox/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +    gappsWrapperArgs+=(
> +      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH:$out/share"
> +    )
> +  '';
> +
> +  meta = {
> +    description = "Privacy-focused, multi-platform web browser";
> +    homepage = "https://www.waterfox.net/";

I have implement this, but now I wonder if `downloadPage` should point to `https://www.waterfox.net/download/` instead? Is the consensus to always point to the github page when available?
