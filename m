From: "ElleNajt" <ElleNajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Dataframe_image init
Date: Sun, 09 Mar 2025 20:51:47 +0000
Message-ID: <388352.rc1986417379@nixpkgs.nixlore.dev>
In-Reply-To: <388352.rc1986403445@nixpkgs.nixlore.dev>
References: <388352@nixpkgs.nixlore.dev> <388352.rc1986403445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388352#discussion_r1986417379
X-GitHub-Login: ElleNajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataframe_image/default.nix b/pkgs/development/python-modules/dataframe_image/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    # I've left in selenium/firefox dependencies I used as comments for
> +    # convenience.
> +
> +  ];
> +
> +  meta = with lib; {
> +    description = "Embed pandas DataFrames as images in pdf and markdown files when converting from Jupyter Notebooks";
> +    homepage = "https://github.com/dexplo/dataframe_image";

Thanks, fixed!
