From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: init at 0.4.8
Date: Thu, 17 Oct 2024 14:08:42 +0000
Message-ID: <316266.rc1804861216@nixpkgs.nixlore.dev>
In-Reply-To: <316266.r2375369522@nixpkgs.nixlore.dev>
References: <316266@nixpkgs.nixlore.dev> <316266.r2375369522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316266#discussion_r1804861216
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/meteorology/supercell-wx/default.nix b/pkgs/applications/science/meteorology/supercell-wx/default.nix
> @@ -0,0 +1,154 @@
> [...]
> +  name = "supercell-wx";
> +  inherit version;
> +  inherit src;
> +
> +  meta = {
> +    homepage = "https://supercell-wx.rtfd.io";
> +    downloadPage = "https://github.com/dpaulat/supercell-wx/releases";
> +    description = ''

This is better suited for `longDescription`. `description` should be one line, max. 100 characters
