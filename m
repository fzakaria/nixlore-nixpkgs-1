From: "aware70" <aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: init at 0.4.8
Date: Sat, 26 Oct 2024 18:01:11 +0000
Message-ID: <316266.rc1817898729@nixpkgs.nixlore.dev>
In-Reply-To: <316266.rc1804861216@nixpkgs.nixlore.dev>
References: <316266@nixpkgs.nixlore.dev> <316266.rc1804861216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316266#discussion_r1817898729
X-GitHub-Login: aware70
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

Thanks for the input! I will work to address these.
